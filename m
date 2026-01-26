From: "VanDoge" <VanDoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd / run0: run0 faild to start
Date: Mon, 26 Jan 2026 04:39:49 +0000
Message-ID: <483872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483872
X-GitHub-Login: VanDoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

[steven@Ryzen5600G:~]$ SYSTEMD_LOG_LEVEL=debug run0 whoami
Using pty stdio mode.
Setting XDG_SESSION_CLASS to 'user-early-light'.
Bus n/a: changing state UNSET → OPENING
sd-bus: starting bus by connecting to /run/dbus/system_bus_socket...
Bus n/a: changing state OPENING → AUTHENTICATING
Successfully forked off '(polkit-agent)' as PID 3899.
Skipping PR_SET_MM, as we don't have privileges.
Successfully forked off '(sd-askpwagent)' as PID 3904.
Skipping PR_SET_MM, as we don't have privileges.
Bus n/a: changing state AUTHENTICATING → HELLO
Sent message type=method_call sender=n/a destination=org.freedesktop.DBus path=/org/freedesktop/DBus interface=org.freedesktop.DBus member=Hello cookie=1 reply_cookie=0 signature=n/a error-name=n/a error-message=n/a
Got message type=method_return sender=org.freedesktop.DBus destination=:1.88 path=n/a interface=n/a member=n/a  cookie=1 reply_cookie=1 signature=s error-name=n/a error-message=n/a
Bus n/a: changing state HELLO → RUNNING
Sent message type=method_call sender=n/a destination=org.freedesktop.systemd1 path=/org/freedesktop/systemd1 interface=org.freedesktop.systemd1.Manager member=StartTransientUnit cookie=2 reply_cookie=0 signature=ssa(sv)a(sa(sv)) error-name=n/a error-message=n/a
Failed to open /run/systemd/ask-password-block/136:0: No such file or directory
Got message type=error sender=:1.4 destination=:1.88 path=n/a interface=n/a member=n/a  cookie=1442 reply_cookie=2 signature=s error-name=org.freedesktop.DBus.Error.AccessDenied error-message=Permission denied
Failed to start transient service unit: Access denied
Bus n/a: changing state RUNNING → CLOSED

### Steps to reproduce

run run0 on nixos with cosmic desktop

not sure if its a cosmic or a systemd issue

### Expected behaviour

user should be prompted for a psw

### Screenshots

_No response_

### Relevant log output

```console
[steven@Ryzen5600G:~]$ SYSTEMD_LOG_LEVEL=debug run0 whoami
Using pty stdio mode.
Setting XDG_SESSION_CLASS to 'user-early-light'.
Bus n/a: changing state UNSET → OPENING
sd-bus: starting bus by connecting to /run/dbus/system_bus_socket...
Bus n/a: changing state OPENING → AUTHENTICATING
Successfully forked off '(polkit-agent)' as PID 3899.
Skipping PR_SET_MM, as we don't have privileges.
Successfully forked off '(sd-askpwagent)' as PID 3904.
Skipping PR_SET_MM, as we don't have privileges.
Bus n/a: changing state AUTHENTICATING → HELLO
Sent message type=method_call sender=n/a destination=org.freedesktop.DBus path=/org/freedesktop/DBus interface=org.freedesktop.DBus member=Hello cookie=1 reply_cookie=0 signature=n/a error-name=n/a error-message=n/a
Got message type=method_return sender=org.freedesktop.DBus destination=:1.88 path=n/a interface=n/a member=n/a  cookie=1 reply_cookie=1 signature=s error-name=n/a error-message=n/a
Bus n/a: changing state HELLO → RUNNING
Sent message type=method_call sender=n/a destination=org.freedesktop.systemd1 path=/org/freedesktop/systemd1 interface=org.freedesktop.systemd1.Manager member=StartTransientUnit cookie=2 reply_cookie=0 signature=ssa(sv)a(sa(sv)) error-name=n/a error-message=n/a
Failed to open /run/systemd/ask-password-block/136:0: No such file or directory
Got message type=error sender=:1.4 destination=:1.88 path=n/a interface=n/a member=n/a  cookie=1442 reply_cookie=2 signature=s error-name=org.freedesktop.DBus.Error.AccessDenied error-message=Permission denied
Failed to start transient service unit: Access denied
Bus n/a: changing state RUNNING → CLOSED
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6-xanmod1, NixOS, 26.05 (Yarara), 26.05pre933481.c5296fdd05cf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483872
