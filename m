From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: systemd-portabled does not look in /usr/lib/systemd/system of images
Date: Tue, 28 Apr 2026 22:48:57 +0000
Message-ID: <514579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514579
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

systemd [portable services](https://systemd.io/PORTABLE_SERVICES/) can be used to distribute system services into a self-contained disk image. The format supports services that exist in the directories `/etc/systemd/system` and `/usr/lib/systemd/system` from within the disk image or directory (systemd-portabled supports both).

On NixOS, systemd was modified to not look at `/usr/lib/systemd/system` for service files, as NixOS does not have this directory.
But this also means portable services that use this layout are not usable.

### Steps to reproduce

1. Create a portable service
```bash
mkdir -p hello-world/{etc,usr/lib/systemd/system}
cat > hello-world/etc/os-release <<EOF
ID=hello-world
EOF
cat > hello-world/usr/lib/systemd/system/hello-world.service <<EOF
[Unit]
Description=hello world portable service

[Service]
# This will fail at runtime; doesn't matter for this example
ExecStart=/usr/bin/hello
EOF
```
2. Try attaching
```bash
$ sudo portablectl attach ./hello-world
AttachImage failed: Couldn't find any matching unit files in image '/var/tmp/portable-issue/hello-world', refusing.
```
3. Move the service file
```bash
mkdir -p hello-world/etc/systemd/system
mv hello-world/usr/lib/systemd/system/hello-world.service hello-world/etc/systemd/system
```
4. Try again (successfully)
```bash
$ sudo portablectl attach ./hello-world
(Matching unit files with prefix 'hello-world'.)
Created directory /etc/systemd/system.attached.
Created directory /etc/systemd/system.attached/hello-world.service.d.
Written /etc/systemd/system.attached/hello-world.service.d/20-portable.conf.
Created symlink /etc/systemd/system.attached/hello-world.service.d/10-profile.conf → /nix/store/9rpism89x6lyjcwzzkp6kana25rs03nn-systemd-260.1/lib/systemd/portable/profile/default/service.conf.
Copied /var/tmp/portable-issue/hello-world/etc/systemd/system/hello-world.service → /etc/systemd/system.attached/hello-world.service.
Created symlink /etc/portables/hello-world → /var/tmp/portable-issue/hello-world.
```
(Use `sudo portablectl detach ./hello-world` to cleanup)

### Expected behaviour

Portable services should work, regardless of whether the service file is under `/usr/lib/systemd/system` or `/etc/systemd/system`.

### Screenshots

_No response_

### Relevant log output
```console
$ sudo SYSTEMD_LOG_LEVEL=7 portablectl attach ./hello-world
(Matching unit files with prefix 'hello-world'.)
Bus n/a: changing state UNSET → OPENING
sd-bus: starting bus by connecting to /run/dbus/system_bus_socket...
Bus n/a: changing state OPENING → AUTHENTICATING
Bus n/a: changing state AUTHENTICATING → HELLO
Sent message type=method_call sender=n/a destination=org.freedesktop.DBus path=/org/freedesktop/DBus interface=org.freedesktop.DBus member=Hello cookie=1 reply_cookie=0 signature=n/a error-name=n/a error-message=n/a
Got message type=method_return sender=org.freedesktop.DBus destination=:1.446 path=n/a interface=n/a member=n/a  cookie=4294967295 reply_cookie=1 signature=s error-name=n/a error-message=n/a
Bus n/a: changing state HELLO → RUNNING
Sent message type=method_call sender=n/a destination=org.freedesktop.portable1 path=/org/freedesktop/portable1 interface=org.freedesktop.portable1.Manager member=AttachImage cookie=2 reply_cookie=0 signature=sassbs error-name=n/a error-message=n/a
Got message type=error sender=:1.447 destination=:1.446 path=n/a interface=n/a member=n/a  cookie=4 reply_cookie=2 signature=s error-name=org.freedesktop.DBus.Error.InvalidArgs error-message=Couldn't find any matching unit files in image '/var/tmp/portable-issue/hello-world', refusing.
AttachImage failed: Couldn't find any matching unit files in image '/var/tmp/portable-issue/hello-world', refusing.
Bus n/a: changing state RUNNING → CLOSED

-----------------------------------------------------------------------------------------------------
$ # This is after adding SYSTEMD_LOG_LEVEL=7 to systemd-portabled via drop-in
$ journalctl -eu systemd-portabled
Apr 28 17:46:16 kestrel systemd[1]: Started Portable Service Manager.
Apr 28 17:46:16 kestrel systemd-portabled[59081]: Got message type=method_return sender=org.freedesktop.DBus destination=:1.447 path=n/a interface=n/a member=n/a  cookie=4294967295 reply_cookie=3 signature=u error-name=n/a error-message=n/a
Apr 28 17:46:16 kestrel systemd-portabled[59081]: Inode '//var/tmp/portable-issue/hello-world' has wrong type, found 'dir'.
Apr 28 17:46:16 kestrel systemd-portabled[59081]: Found entry '/var/tmp/portable-issue/hello-world' but previously found entry '/var/tmp/portable-issue/hello-world' matches better, hence skipping entry.
Apr 28 17:46:16 kestrel systemd-portabled[59081]: Failed to open unit path '/etc/systemd/system.control', ignoring: No such file or directory
Apr 28 17:46:16 kestrel systemd-portabled[59081]: Failed to open unit path '/run/systemd/system.control', ignoring: No such file or directory
Apr 28 17:46:16 kestrel systemd-portabled[59081]: Failed to open unit path '/run/systemd/transient', ignoring: No such file or directory
Apr 28 17:46:16 kestrel systemd-portabled[59081]: Failed to open unit path '/run/systemd/generator.early', ignoring: No such file or directory
Apr 28 17:46:16 kestrel systemd-portabled[59081]: Failed to open unit path '/etc/systemd/system', ignoring: No such file or directory
Apr 28 17:46:16 kestrel systemd-portabled[59081]: Failed to open unit path '/nix/var/nix/profiles/default/lib/systemd/system', ignoring: No such file or directory
Apr 28 17:46:16 kestrel systemd-portabled[59081]: Failed to open unit path '/etc/systemd/system.attached', ignoring: No such file or directory
Apr 28 17:46:16 kestrel systemd-portabled[59081]: Failed to open unit path '/run/systemd/system', ignoring: No such file or directory
Apr 28 17:46:16 kestrel systemd-portabled[59081]: Failed to open unit path '/run/systemd/system.attached', ignoring: No such file or directory
Apr 28 17:46:16 kestrel systemd-portabled[59081]: Failed to open unit path '/run/systemd/generator', ignoring: No such file or directory
Apr 28 17:46:16 kestrel systemd-portabled[59081]: Failed to open unit path '/nix/store/9rpism89x6lyjcwzzkp6kana25rs03nn-systemd-260.1/lib/systemd/system', ignoring: No such file or directory
Apr 28 17:46:16 kestrel systemd-portabled[59081]: Failed to open unit path '/run/systemd/generator.late', ignoring: No such file or directory
Apr 28 17:46:16 kestrel systemd-portabled[59081]: Sent message type=error sender=n/a destination=:1.446 path=n/a interface=n/a member=n/a cookie=4 reply_cookie=2 signature=s error-name=org.freedesktop.DBus.Error.InvalidArgs error-message=Couldn't find any matching unit files in image '/var/tmp/portable-issue/hello-world', refusing.
Apr 28 17:46:16 kestrel systemd-portabled[59081]: Failed to process message type=method_call sender=:1.446 destination=org.freedesktop.portable1 path=/org/freedesktop/portable1 interface=org.freedesktop.portable1.Manager member=AttachImage cookie=2 reply_cookie=0 signature=sassbs error-name=n/a error-message=n/a: Couldn't find any matching unit files in image '/var/tmp/portable-issue/hello-world', refusing.
Apr 28 17:46:16 kestrel systemd-portabled[59081]: Got message type=method_return sender=org.freedesktop.DBus destination=:1.447 path=n/a interface=n/a member=n/a  cookie=4294967295 reply_cookie=2 signature=u error-name=n/a error-message=n/a
Apr 28 17:46:16 kestrel systemd-portabled[59081]: Successfully acquired requested service name.
Apr 28 17:46:46 kestrel systemd-portabled[59081]: Idle for 30s, exiting.
Apr 28 17:46:46 kestrel systemd-portabled[59081]: Notify message sent to '/run/systemd/notify': "STOPPING=1\x0aSTATUS=Shutting down..."
Apr 28 17:46:46 kestrel systemd-portabled[59081]: Sent message type=method_call sender=n/a destination=org.freedesktop.DBus path=/org/freedesktop/DBus interface=org.freedesktop.DBus member=AddMatch cookie=5 reply_cookie=0 signature=s error-name=n/a error-message=n/a
Apr 28 17:46:46 kestrel systemd-portabled[59081]: Sent message type=method_call sender=n/a destination=org.freedesktop.DBus path=/org/freedesktop/DBus interface=org.freedesktop.DBus member=ReleaseName cookie=6 reply_cookie=0 signature=s error-name=n/a error-message=n/a
Apr 28 17:46:46 kestrel systemd-portabled[59081]: Got message type=method_return sender=org.freedesktop.DBus destination=:1.447 path=n/a interface=n/a member=n/a  cookie=4294967295 reply_cookie=5 signature= error-name=n/a error-message=n/a
Apr 28 17:46:46 kestrel systemd-portabled[59081]: Match sender='org.freedesktop.DBus',type='signal',interface='org.freedesktop.DBus',member='NameOwnerChanged',path='/org/freedesktop/DBus',arg0='org.freedesktop.portable1',arg1=':1.447',arg2='' successfully installed.
Apr 28 17:46:46 kestrel systemd-portabled[59081]: Got message type=signal sender=org.freedesktop.DBus destination=:1.447 path=/org/freedesktop/DBus interface=org.freedesktop.DBus member=NameLost  cookie=4294967295 reply_cookie=0 signature=s error-name=n/a error-message=n/a
Apr 28 17:46:46 kestrel systemd-portabled[59081]: Got message type=signal sender=org.freedesktop.DBus destination=n/a path=/org/freedesktop/DBus interface=org.freedesktop.DBus member=NameOwnerChanged  cookie=4294967295 reply_cookie=0 signature=sss error-name=n/a error-message=n/a
Apr 28 17:46:46 kestrel systemd-portabled[59081]: Bus n/a: changing state RUNNING → CLOSED
Apr 28 17:46:46 kestrel systemd-portabled[59081]: Notify message sent to '/run/systemd/notify': "EXIT_STATUS=0"
Apr 28 17:46:46 kestrel systemd[1]: systemd-portabled.service: Deactivated successfully.
```
### Additional context

I believe this is a byproduct of one of the NixOS-specific patches that removes `/usr/lib/systemd/system` from the service search path.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.1, NixOS, 26.05 (Yarara), 26.05.20260422.0726a0e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/75bkaivfbwq3x8cs7155hag7hs1chjcx-source`

### Notify maintainers

@flokli @nikstur @ElvishJerricco @LordGrimmauld @aanderse @arianvp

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
GitHub: https://github.com/NixOS/nixpkgs/issues/514579
