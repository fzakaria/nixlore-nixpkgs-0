From: "juan-sebastian" <juan-sebastian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pam: security.pam.services.<name>.logFailures option does not work - pam_faillock misconfigured
Date: Mon, 02 Feb 2026 12:16:44 +0000
Message-ID: <486259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486259
X-GitHub-Login: juan-sebastian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The security.pam.services.<name>.logFailures option is documented to enable authentication failure logging, but it does not work correctly. When enabled, pam_faillock is added to the PAM stack but is improperly configured, resulting in no failure tracking or logging.
Current behavior:
- Setting logFailures = true adds pam_faillock.so to the PAM stack
- However, the module is added without required arguments (preauth, authfail, authsucc)
- The module is added in the wrong position (account phase instead of auth phase)
- No failures are recorded and no log files/directories are created
Root cause:
In nixos/modules/security/pam.nix (lines ~800-805), the faillock module is configured as:
{
  name = "faillock";
  enable = cfg.logFailures;
  control = "required";
  modulePath = "${package}/lib/security/pam_faillock.so";
}
This configuration is incomplete. According to pam_faillock(8), this module requires:
1. Two separate auth phase entries: one with preauth argument (before authentication) and one with authfail argument (after failed authentication)
2. Optionally an authsucc entry: to clear failures on successful authentication
3. Proper positioning: in the auth stack, not just generically added
Additional issues:
- The option description mentions /var/log/faillog (the old pam_faillog path), but the implementation uses pam_faillock which stores data in /var/run/faillock/ or /var/log/faillock/ depending on configuration

### Steps to reproduce

1. Configure NixOS with:
security.pam.services.sddm = {
  enableGnomeKeyring = true;
  logFailures = true;
};
2. Rebuild and reboot:
sudo nixos-rebuild switch
3. Check the generated PAM configuration:
cat /etc/pam.d/sddm
cat /etc/pam.d/login  # sddm includes this
4. Try to check faillock status:
faillock --user <username>
5. Check for faillock data:
ls -la /var/run/faillock/
ls -la /var/log/faillock/

### Expected behaviour

When logFailures = true is set, should log the failures in the indicated file

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.65, NixOS, 25.11 (Xantusia), 25.11.20260113.2c3e5ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/g17107z4rly7w13gmcsmy68m2g9vxwqz-source`

### Notify maintainers

@aszlig @Ma27 @symphorien

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/486259
