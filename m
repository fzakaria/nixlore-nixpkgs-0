From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/howdy: incompatible with polkit-127
Date: Mon, 26 Jan 2026 04:11:48 +0000
Message-ID: <483867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483867
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Polkit authentication exits immediately, because howdy cannot access the camera device.
`sudo` works fine with howdy.

### Steps to reproduce

- Use howdy module and polkit-127(already in nixos-unstable)
- Trigger polkit(for example, open kde partition manager)
- Authentication fails, polkit exits immediately without the ir emitter flashing.

### Expected behaviour

Polkit should work with howdy

### Screenshots

_No response_

### Relevant log output
```console
2026/1/26 10:59	polkit-kde-authentication-agent-1	Listener adapter polkit_qt_listener_initiate_authentication
2026/1/26 10:59	polkit-kde-authentication-agent-1	GSimpleAsyncResult: 0x559363cb19a0
2026/1/26 10:59	polkit-kde-authentication-agent-1	polkit_qt_listener_initiate_authentication callback for  0x559363c94940
2026/1/26 10:59	polkit-kde-authentication-agent-1	Initiating authentication
2026/1/26 10:59	polkit-kde-authentication-agent-1	Action description has been found
2026/1/26 10:59	polkit-kde-authentication-agent-1	qrc:/qml/QuickAuthDialog.qml:57:5: QML Shortcut: Shortcut: Only binding to one of multiple key bindings associated with 70. Use 'sequences: [ <key> ]' to bind to all of them.
2026/1/26 10:59	polkit-kde-authentication-agent-1	User:  "unix-user:hhr"
2026/1/26 10:59	polkit-kde-authentication-agent-1	Trying again
2026/1/26 10:59	systemd	Created slice Slice /system/polkit-agent-helper.
2026/1/26 10:59	systemd	Starting Authorization Manager Agent Helper (PID 2345/UID 1000)...
2026/1/26 10:59	systemd-timesyncd	Contacted time server 119.28.206.193:123 (1.nixos.pool.ntp.org).
2026/1/26 10:59	user@1000.service	Unknown line 'Howdy could not find a camera device at the path specified in the config file.' from helper
2026/1/26 10:59	polkit-kde-authentication-agent-1	COMPLETED
2026/1/26 10:59	polkit-kde-authentication-agent-1	Completed:  false
2026/1/26 10:59	polkit-kde-authentication-agent-1	Finishing obtaining privileges
2026/1/26 10:59	polkit-kde-authentication-agent-1	Trying again
2026/1/26 10:59	systemd	Starting Authorization Manager Agent Helper (PID 2345/UID 1000)...
2026/1/26 10:59	pam_howdy	Failure, not possible to open camera at configured path
2026/1/26 10:59	pam_howdy	pam_unix(polkit-1:auth): conversation failed
2026/1/26 10:59	pam_howdy	pam_unix(polkit-1:auth): auth could not identify password for [hhr]
2026/1/26 10:59	systemd-timesyncd	Contacted time server 119.28.206.193:123 (1.nixos.pool.ntp.org).
2026/1/26 10:59	systemd	polkit-agent-helper@0-32775-2345_2346-1000.service: Deactivated successfully.
2026/1/26 10:59	systemd	Finished Authorization Manager Agent Helper (PID 2345/UID 1000).
2026/1/26 10:59	user@1000.service	Unknown line 'Howdy could not find a camera device at the path specified in the config file.' from helper
2026/1/26 10:59	polkit-kde-authentication-agent-1	COMPLETED
2026/1/26 10:59	polkit-kde-authentication-agent-1	Completed:  false
2026/1/26 10:59	polkit-kde-authentication-agent-1	Finishing obtaining privileges
2026/1/26 10:59	polkit-kde-authentication-agent-1	Trying again
2026/1/26 10:59	systemd	Starting Authorization Manager Agent Helper (PID 2345/UID 1000)...
2026/1/26 10:59	pam_howdy	Failure, not possible to open camera at configured path
2026/1/26 10:59	pam_howdy	pam_unix(polkit-1:auth): conversation failed
2026/1/26 10:59	pam_howdy	pam_unix(polkit-1:auth): auth could not identify password for [hhr]
2026/1/26 10:59	systemd-timesyncd	Contacted time server 119.28.206.193:123 (1.nixos.pool.ntp.org).
2026/1/26 10:59	systemd	polkit-agent-helper@1-12294-2345_2346-1000.service: Deactivated successfully.
2026/1/26 10:59	systemd	Finished Authorization Manager Agent Helper (PID 2345/UID 1000).
2026/1/26 10:59	user@1000.service	Unknown line 'Howdy could not find a camera device at the path specified in the config file.' from helper
2026/1/26 10:59	polkit-kde-authentication-agent-1	COMPLETED
2026/1/26 10:59	polkit-kde-authentication-agent-1	Completed:  false
2026/1/26 10:59	polkit-kde-authentication-agent-1	Finishing obtaining privileges
2026/1/26 10:59	polkit-kde-authentication-agent-1	Listener adapter polkit_qt_listener_initiate_authentication_finish
2026/1/26 10:59	polkit-kde-authentication-agent-1	polkit_qt_listener_initiate_authentication_finish callback for  0x559363c94940
2026/1/26 10:59	polkit-kde-authentication-agent-1	Finish obtain authorization: false
2026/1/26 10:59	polkitd	Operator of unix-session:2 FAILED to authenticate to gain authorization for action org.kde.kpmcore.externalcommand.init for unix-process:50234:4043488 [partitionmanager] (owned by unix-user:hhr)
2026/1/26 10:59	polkit-kde-authentication-agent-1	Dialog cancelled
2026/1/26 10:59	polkit-kde-authentication-agent-1	Finishing obtaining privileges
2026/1/26 10:59	polkit-kde-authentication-agent-1	Finish obtain authorization: false
2026/1/26 10:59	pam_howdy	Failure, not possible to open camera at configured path
2026/1/26 10:59	pam_howdy	pam_unix(polkit-1:auth): conversation failed
2026/1/26 10:59	pam_howdy	pam_unix(polkit-1:auth): auth could not identify password for [hhr]
2026/1/26 10:59	systemd	polkit-agent-helper@2-12295-2345_2346-1000.service: Deactivated successfully.
2026/1/26 10:59	systemd	Finished Authorization Manager Agent Helper (PID 2345/UID 1000).
```
### Additional context

There are some workarounds:
https://github.com/polkit-org/polkit/issues/623
https://github.com/boltgolt/howdy/issues/1077#issuecomment-3693110823

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.7, NixOS, 26.05 (Yarara), 26.05.20260125.7092942`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/d8j92fgpl4jb4rfh0b9wxn53ggy6sphb-source`

### Notify maintainers

@fufexan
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
GitHub: https://github.com/NixOS/nixpkgs/issues/483867
