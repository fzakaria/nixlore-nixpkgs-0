From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] netbird: fix ssh rule for multiple clients
Date: Sat, 08 Aug 2026 09:37:41 +0000
Message-ID: <550440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550440
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!NOTE]
> **Automation disclosure.** The design and decisions here are mine. I used Claude Code
> (`claude-opus-5`) as a writing and verification aid for the code.

The NetBird client daemon tries to maintain `/etc/ssh/ssh_config.d/99-netbird.conf`, the file carrying `ProxyCommand <netbird> ssh proxy %h %p`. That is how upstream wires NetBird's JWT/SSO authentication into stock OpenSSH (`netbird ssh proxy --help`: *"Internal command used by SSH ProxyCommand to handle JWT authentication"*). Without it, `ssh <netbird-peer>` never gets SSO and falls through to password auth, while `netbird-<client> ssh <peer>` works:
```
$ ssh -vv peer-01
debug1: Remote protocol version 2.0, remote software version NetBird-SSH-Server-0.76.1 NetBird-JWT-Required
debug1: Authentications that can continue: password
```
On NixOS the daemon's writer cannot work, for three independent reasons:

1. **The unit cannot write the file.** `hardened = true`, the default for every suffixed client, and for every setup not using `services.netbird.enable`, sets `ProtectSystem = "strict"` with no `ReadWritePaths`, so `/etc` is read-only:

   ```
   $ journalctl -u netbird-work
   WARN client/internal/engine_ssh.go:118: failed to update SSH client config:
        create temp SSH config: open /etc/ssh/ssh_config.d/99-netbird.conf.<rand>.tmp:
        read-only file system
   ```
   Not transient, it retries and fails on every management reconnect, spamming the journal.

2. **The file name is a hardcoded constant** in the binary. The only related env vars are `NB_DISABLE_SSH_CONFIG` and `NB_FORCE_SSH_CONFIG`; there is no override for the directory or name. With N suffixed clients, all N daemons write the same path and clobber each other, the per-client suffixing this module applies everywhere else (`suffixedName`, `dir.baseName`, `bin.suffix`) has no upstream counterpart here.

3. **The generated `ProxyCommand` names the wrong binary.** The daemon writes its own `os.Executable()`. `client.wrapper` is a `makeWrapper` script that `--set-default`s `NB_CONFIG` and `NB_DAEMON_ADDR` before `exec`ing `lib.getExe cfg.package`, so `os.Executable()` is the *unwrapped* store path. `netbird ssh proxy` then resolves its profile from the defaults (`/var/lib/netbird/default.json`, `unix:///var/run/netbird/sock`), the default client, which on a suffixed-only host does not exist.

And regardless of all three: **`/etc/ssh/ssh_config` on NixOS never includes `ssh_config.d`.** `nixos/modules/programs/ssh.nix` emits only two hardcoded store-path includes (libvirt, systemd-ssh-proxy), so a file dropped in that directory is read by nothing.

## Changes

- `NB_DISABLE_SSH_CONFIG` now defaults to `"true"` for every client, stopping the failed writes and the journal spam. It is a `mkOptionDefault`, so it stays overridable.
- New opt-in `services.netbird.clients.<name>.ssh.enable` adds the equivalent block to `programs.ssh.extraConfig`, pointing at that client's wrapper. Several clients can enable it side by side. `programs/gnupg.nix` already uses the same `Match … exec` mechanism.
```nix
services.netbird.clients.work = {
  port = 51821;
  ssh.enable = true;
};
```
emits, ahead of the generated `Host *`:
```
# NetBird JWT/SSO authentication for netbird-work
Match exec "…/netbird-work-ssh-match '%h'" exec "…/netbird-work ssh detect '%h' '%p'"
    ProxyCommand …/netbird-work ssh proxy %h %p
    UserKnownHostsFile /dev/null
    StrictHostKeyChecking no
    LogLevel ERROR
Match all
```
### Why the `Match` is not gated on `netbird ssh detect` alone

Upstream scopes its snippet with `Match host * exec "<netbird> ssh detect %h %p"`. `detect` decides **purely from the target's self-advertised SSH banner**. With a fake listener and no netbird daemon at all (`NB_DAEMON_ADDR=unix:///nonexistent/sock`):
```
banner "SSH-2.0-NetBird-SSH-Server-0.76.1 NetBird-JWT-Required"  -> detect exit=0  (match)
banner "SSH-2.0-OpenSSH_9.6"                                    -> detect exit=2  (no match)
```
The block turns off host key verification for matched hosts, and `programs.ssh.extraConfig` is system-wide, so gating that on a value the target controls would let any on-path host switch the defense off.

So `ssh.enable` generates a small per-client script that asks the **local daemon** whether the target is one of *its* peers (`netbird status --json`), and requires **both** criteria. ssh evaluates them left to right and stops at the first failure, so the cheap daemon lookup runs first and `detect` only runs for confirmed peers.

Both are needed. Dropping `detect` would break `ssh <peer>` for peers not running NetBird's SSH server, off by default upstream (`ServerSSHAllowed`), turning a working WireGuard connection into an SSO prompt and then a failure. Dropping the daemon lookup is the spoofing hole above. Ordered this way a lying host can only *fail* the second criterion and opt itself out, which is the safe direction; it can never satisfy the first.

Measured on a two-client host:

| client daemon | target | result |
|---|---|---|
| A | a peer of A (short name, FQDN, uppercase, trailing dot, peer IP) | match |
| B | that same peer of A | no match |
| A or B | `github.com`, `evil.example.com` | no match |
| daemon up but logged out | anything | no match |

The B row is a bonus the banner probe could never deliver: two clients on one host no longer collide, because each daemon only knows its own peers.

It fails **closed and fast**. A `test -S <runtime>/sock` guard short-circuits when the daemon is down or the caller is outside a `hardened` client's group (the runtime dir is `0750`), 0.00 s in both cases, rather than waiting out the timeout. In-group steady state is ~0.1 s, capped by `timeout 2` per enabled client. It runs on every `ssh` invocation on the machine, which is why the option is opt-in and off by default.

`StrictHostKeyChecking no` / `UserKnownHostsFile /dev/null` mirror upstream's snippet and are not a loss of verification: OpenSSH is talking to a local `netbird ssh proxy` process over stdio, and the real peer's host key is checked one hop further in, by the daemon. The closing `Match all` restores global scope, without it the block would silently capture whatever another module appends to the shared `extraConfig` (verified: a following `Compression yes` was swallowed).

## Reproducer
```nix
services.netbird.enable = false;
services.netbird.clients.work = { port = 51822; autoStart = false; };
```
Start `netbird-work`, log in, then `journalctl -u netbird-work | grep 'update SSH client config'`.

## Worth fixing upstream too

This module can drop its own snippet once either lands:

- `99-netbird.conf`'s path/name should be configurable (env or flag), mirroring the existing `NB_CONFIG` / `NB_DAEMON_ADDR` / `NB_STATE_DIR` pattern, so multiple profiles on one host can coexist.
- The generated `ProxyCommand` should carry `--config` / `--daemon-addr` (or use `os.Args[0]`) so it reconnects to the profile that generated it, and `ssh detect` should consult the daemon's peer list rather than the target's banner.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

`nixosTests.netbird` is extended with `ssh.enable` coverage and passes. No package expression is touched, so `passthru.tests` and `nixpkgs-review` are not applicable here.

cc @nazarewk (module maintainer)

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

This is less critical than it seems: people can avoid `services.netbird.(client|tunnel).<name>...` entirely, since profiles now exist as an alternative.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550440
base-commit: 1370bb357dec5432203efbd7683306628eb34fdb
