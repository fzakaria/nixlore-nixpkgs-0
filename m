From: "Zebradil" <Zebradil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tailscale: autoconnect exits while tailscaled runs from a cached netmap, node never logs in again
Date: Tue, 17 Nov 2026 11:37:43 +0000
Message-ID: <589474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/589474
X-GitHub-Login: Zebradil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`tailscaled-autoconnect` can exit before the control server has accepted the node. If the control server then asks the node to log in again, nothing sends the auth key, and the node stays logged out.

How it happens:

1. tailscaled starts with a netmap cached on disk and switches to `Running` at once, before it has contacted the control server.
2. Autoconnect sees `Running`, logs "Tailscale is running" and exits.
3. The control server refuses the node. In my case it was an ephemeral node that was removed while the host was powered off.
4. tailscaled gets an auth URL but stays in `Running`, because a netmap is present.

The problem is hard to notice locally: `tailscale0` keeps its old 100.x address from the cache, so it only shows up when something needs the tailnet.

### Steps to reproduce

Two things matter for reproducing this:

- **The node must be removed while tailscaled is stopped**, so control rejects it when tailscaled starts again.
- **The stopped session must have started with a live login.** On 1.104.6, a session that started from the cache left no cache behind, so do not restart tailscaled before stopping it.

Steps:

1. Set `services.tailscale.authKeyFile` to an auth key or OAuth client secret.
2. Boot and let the node register.
3. Check that `/var/lib/tailscale/profile-data/*/netmap-cache/` holds files. The control server decides whether netmaps get cached.
4. Run `systemctl stop tailscaled`.
5. Remove the node in the admin console. In the real case, the host was powered off for longer than the ephemeral cleanup delay (30 to 60 minutes).
6. Run `systemctl start tailscaled`.

Result:

- `journalctl -u tailscaled-autoconnect` shows "Tailscale is running", and the unit has exited.
- `tailscale status` lists the node as `offline`.
- `tailscale status --json` shows `BackendState: Running`, `AuthURL` set and `Self.Online: false`.

### Expected behaviour

Autoconnect notices that the control server asks for a login and sends the auth key, the same as when tailscaled starts without a cached netmap.

### Relevant log output

Reproduction with the steps above:
```console
11:59:15.802 tailscaled[94531]: Start: loaded netmap from disk cache; 0 peers
11:59:15.803 tailscaled[94531]: Switching ipn state NoState -> Starting (WantRunning=true, nm=true)
11:59:15.896 tailscaled[94531]: Switching ipn state Starting -> Running (WantRunning=true, nm=true)
11:59:15.901 tailscaled-autoconnect-start[94577]: Tailscale is running
11:59:15.903 systemd[1]: Started tailscaled-autoconnect.service.
11:59:15.907 systemd[1]: tailscaled-autoconnect.service: Deactivated successfully.
11:59:15.976 tailscaled[94531]: control: RegisterReq: got response; nodeKeyExpired=false, machineAuthorized=false; authURL=true
11:59:15.976 tailscaled[94531]: control: AuthURL is https://login.tailscale.com/a/<redacted>
```
A minute later the state is unchanged: `Running`, `AuthURL` set, `Self.Online: false`. The admin console shows the node as offline.

The original case, on the first boot after the host had been off for three hours:
```console
03:13:48 tailscaled[1053]: Start: loaded netmap from disk cache; 0 peers
03:13:48 tailscaled[1053]: Switching ipn state NoState -> Starting (WantRunning=true, nm=true)
03:13:48 tailscaled[1053]: control: client.Login(0)
03:13:48 tailscaled[1053]: control: doLogin(regen=false, hasUrl=false)
03:13:48 tailscaled[1053]: Switching ipn state Starting -> Running (WantRunning=true, nm=true)
03:13:48 tailscaled-autoconnect-start[1095]: Tailscale is running
03:13:48 systemd[1]: Started tailscaled-autoconnect.service.
03:13:48 systemd[1]: tailscaled-autoconnect.service: Deactivated successfully.
03:13:48 tailscaled[1053]: control: RegisterReq: onode= node=[wMwtN] fup=false nks=false
03:13:49 tailscaled[1053]: control: RegisterReq: got response; nodeKeyExpired=false, machineAuthorized=false; authURL=true
03:13:49 tailscaled[1053]: control: AuthURL is https://login.tailscale.com/a/<redacted>
03:13:49 tailscaled[1053]: popBrowserAuthNow(""): url=true, key-expired=false
```
### Additional context

- On later boots tailscaled started without the cache and reported `NeedsLogin`, so autoconnect did run `tailscale up`. On my host that then failed because of #509367 (fix: #589794).
- Proposed fix: #589795.
- The issue was analyzed with Claude Code (claude-opus-5-5), which also provided information for this report.

### System metadata
```
nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.63, NixOS, 26.11 (Zokor), 26.11.20261112.2074cc6`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `not found`
```
### Notify maintainers

@mbaillie @mfrw

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/589474
