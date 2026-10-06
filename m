From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freshrss: Unable to update feeds
Date: Tue, 06 Oct 2026 20:46:37 +0000
Message-ID: <571043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571043
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

My freshrss install can't update all the feeds anymore.

### Steps to reproduce

Try to force an update via the GUI or trigger `/nix/store/xxx-FreshRSS-1.30.0/app/actualize_script.php` manually

### Expected behaviour

The feeds are update

### Screenshots

_No response_

### Relevant log output
```console
/nix/store/9rqb5gfyvcxfgg701v0m7pdazvkbm9pb-FreshRSS-1.30.0/app/actualize_script.php 
FreshRSS starting feeds actualization at 2026-10-06T20:38:28+00:00
PHP Warning:  touch(): Utime failed: Read-only file system in /nix/store/9rqb5gfyvcxfgg701v0m7pdazvkbm9pb-FreshRSS-1.30.0/lib/lib_install.php on line 60
PHP Warning:  touch(): Utime failed: Read-only file system in /nix/store/9rqb5gfyvcxfgg701v0m7pdazvkbm9pb-FreshRSS-1.30.0/lib/lib_install.php on line 61
PHP Warning:  touch(): Utime failed: Read-only file system in /nix/store/9rqb5gfyvcxfgg701v0m7pdazvkbm9pb-FreshRSS-1.30.0/lib/lib_install.php on line 63
PHP Warning:  touch(): Utime failed: Read-only file system in /nix/store/9rqb5gfyvcxfgg701v0m7pdazvkbm9pb-FreshRSS-1.30.0/lib/lib_install.php on line 64
PHP Warning:  touch(): Utime failed: Read-only file system in /nix/store/9rqb5gfyvcxfgg701v0m7pdazvkbm9pb-FreshRSS-1.30.0/lib/lib_install.php on line 65
FreshRSS failed requirements:
❌ data: Check permissions on the <em>%1$s</em> directory for <em>%2$s</em> user. The HTTP server must have write permission.
❌ cache: Check permissions on the <em>%1$s</em> directory for <em>%2$s</em> user. The HTTP server must have write permission.
❌ users: Check permissions on the <em>%1$s</em> directory for <em>%2$s</em> user. The HTTP server must have write permissions.
❌ favicons: Check permissions on the <em>%1$s</em> directory for <em>%2$s</em> user. The HTTP server must have write permission.
❌ tokens: Check permissions on <em>./data/tokens</em> directory. HTTP server must have write permission
```
### Additional context

I don't know why I now have problems, I just updated unstable on my end but can't see any changed related to freshrss. Also the config service is happy:
```log
systemctl status freshrss-config
● freshrss-config.service - Set up the state directory for FreshRSS before use
     Loaded: loaded (/etc/systemd/system/freshrss-config.service; enabled; preset: ignored)
     Active: active (exited) since Tue 2026-10-06 22:37:54 CEST; 37s ago
 Invocation: 7fc5df66440349329a31bbaf61e51932
    Process: 274 ExecStart=/nix/store/1qvfn3m97q2a54p34hxxq8idbxq0qfh3-unit-script-freshrss-config-start/bin/freshrss-config-start (code=exited, status=0/SUCCESS)
   Main PID: 274 (code=exited, status=0/SUCCESS)
         IO: 123.7M read, 1.4M written
   Mem peak: 25.3M (swap: 1.2M)
        CPU: 307ms

Okt 06 22:37:53 host systemd[1]: Starting Set up the state directory for FreshRSS before use...
Okt 06 22:37:54 host freshrss-config-start[317]: Reconfiguring FreshRSS…
Okt 06 22:37:54 host freshrss-config-start[335]: FreshRSS updating user “admin”…
Okt 06 22:37:54 host freshrss-config-start[335]: ℹ Remember to re-apply the appropriate access rights, such as:        sudo cli/access-permissions.sh
Okt 06 22:37:54 host systemd[1]: Finished Set up the state directory for FreshRSS before use.
```
The GUI works fine, only the feeds are affected.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.14-12-pve, NixOS, 26.11 (Zokor), 26.11.20261001.c59305b`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `not found`

### Notify maintainers

@Stunkymonkey

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/571043
