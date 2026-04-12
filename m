From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tailscale: autoconnect/reauth seems to fail
Date: Sun, 12 Apr 2026 20:21:33 +0000
Message-ID: <509367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509367
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Recently had to renew my tailscale key, and noticed this failure when rebuilding:
```
-- Boot 2bbb34cf3eb84f89806c5befcbb33c27 --
Apr 12 13:04:24 arios systemd[1]: Starting tailscaled-autoconnect.service...
Apr 12 13:04:24 arios tailscaled-autoconnect-start[1812]: Waiting for Tailscale State = Running or systemd timeout
Apr 12 13:04:24 arios tailscaled-autoconnect-start[1812]: State = NoState
Apr 12 13:04:25 arios tailscaled-autoconnect-start[1812]: Server needs authentication, sending auth key
Apr 12 13:04:25 arios tailscaled-autoconnect-start[1885]: Error: changing settings via 'tailscale up' requires mentioning all
Apr 12 13:04:25 arios tailscaled-autoconnect-start[1885]: non-default flags. To proceed, either re-run your command with --reset or
Apr 12 13:04:25 arios tailscaled-autoconnect-start[1885]: use the command below to explicitly mention the current value of
Apr 12 13:04:25 arios tailscaled-autoconnect-start[1885]: all non-default settings:
Apr 12 13:04:25 arios tailscaled-autoconnect-start[1885]:         tailscale up --auth-key=<REDACTED> --operator=jasper
Apr 12 13:04:25 arios systemd[1]: tailscaled-autoconnect.service: Main process exited, code=exited, status=1/FAILURE
Apr 12 13:04:25 arios systemd[1]: tailscaled-autoconnect.service: Failed with result 'exit-code'.
Apr 12 13:04:25 arios systemd[1]: Failed to start tailscaled-autoconnect.service.
Apr 12 13:04:25 arios systemd[1]: tailscaled-autoconnect.service: Consumed 107ms CPU time, 7M memory peak, 3.2M read from disk.
```
### Steps to reproduce

Force a tailscale reauth? Probably running `tailscale down` and then restarting the autoconnect service would work the same.

### Expected behaviour

Tailscale should reconnect

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
jasper@arios:~/ > nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 26.05 (Yarara), 26.05.20260126.bfc1b8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/12azrzlywd7jmsg1q9n4dpqqgb33p2wl-source`
```
### Notify maintainers

@martinbaillie  @mfrw

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509367
