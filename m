From: "wq9578" <wq9578@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssh: unable to use opensc-pkcs11.so
Date: Sun, 07 Jun 2026 12:15:07 +0000
Message-ID: <529117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529117
X-GitHub-Login: wq9578
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Logging in to a remote server with SSH with a smart card fails with `pin required` (but no actual prompt for entering the PIN).

Using the SSH shipped with macOS (`/usr/bin/ssh`) works.
Reading the card directly with `pkcs11-tool` works.
Using an agent (`ssh-agent -s -P "$PKCS11_SO"`) as suggested [here](https://github.com/NixOS/nixpkgs/issues/526515#issuecomment-4600533792) fails.

For some reason on another machine (host 2) it works, but from a different Nix store path.
Version failing (on both machines): `/nix/store/agnj8gz5q5rzj56qs6xck1sss1qg4k1s-openssh-10.2p1/bin/ssh`
Version succeeding (path exists only on host 2): `/nix/store/adrvddmbdqmpaf2z662s8gsawcfhjzaz-openssh-10.2p1/bin/ssh`

The failing version starts a helper, initializes pkcs11 with `interactive = 0` and prints `pin required` as debug output (debug level 1):
```
debug1: OpenSSH_10.2p1, OpenSSL 3.6.0 1 Oct 2025
...
debug1: Connection established.
debug3: pkcs11_start_helper: start helper for /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so
...
debug3: pkcs11_init: called, interactive = 0
...
pin required
...
user@1.2.3.4: Permission denied (publickey).
```
The succeeding version has no `pkcs11_start_helper` and initializes pkcs11 with `interactive = 1`:
```
debug1: OpenSSH_10.2p1, OpenSSL 3.6.0 1 Oct 2025
...
debug1: Connection established.
debug3: pkcs11_init: called, interactive = 1
debug1: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so: manufacturerID <OpenSC Project> cryptokiVersion 2.20 libraryDescription <OpenSC smartcard framework> libraryVersion 0.26
...
Deferring PIN entry to reader keypad.
...
Last login: Sun Jun  7 12:40:07 2026 from 4.3.2.1
```
### Steps to reproduce

Commands as below (section "Relevant log output").

Setup:

`flake.nix`:
```
...
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/26.05";
    darwin.url = "github:LnL7/nix-darwin";
  };
...
        modules = [
          ...
          ./packages.nix
          ...
        ];
...
```
`packages.nix`:
```
...
  environment.systemPackages = with pkgs; [
    ...
    openssh
    opensc
    ...
  ];

  environment.etc."ssh/ssh_config".text = ''
    # Smart card support
    PKCS11Provider ${pkgs.opensc}/lib/opensc-pkcs11.so
  '';
...
```
### Expected behaviour

Successful login after PIN entry (with PIN entry deferred to reader keypad, not at the keyboard).

### Screenshots

_No response_

### Relevant log output
```console
[Using SSH shipped with nixpkgs:]

ssh -vvv server
debug1: OpenSSH_10.2p1, OpenSSL 3.6.0 1 Oct 2025
...
debug1: Connection established.
debug3: pkcs11_start_helper: start helper for /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so
debug3: pkcs11_start_helper: helper 0 for "/nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so" on fd 4 pid 6118
debug3: pkcs11_add_provider: add /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so
debug1: pkcs11_start_helper: starting /nix/store/agnj8gz5q5rzj56qs6xck1sss1qg4k1s-openssh-10.2p1/libexec/ssh-pkcs11-helper -vvv
debug3: pkcs11_init: called, interactive = 0
debug1: process_add
debug3: process_add: add /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so
debug1: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so: manufacturerID <OpenSC Project> cryptokiVersion 2.20 libraryDescription <OpenSC smartcard framework> libraryVersion 0.26
debug1: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 0: label <... (PIN3)> manufacturerID <...> model <PKCS#15> serial <...> flags 0x50d
pin required
debug1: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 1: label <... (PIN2)> manufacturerID <...> model <PKCS#15> serial <...> flags 0x50d
pin required
debug1: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 2: label <... (PIN1)> manufacturerID <...> model <PKCS#15> serial <...> flags 0x50d
pin required
...
debug1: pkcs11_provider_finalize: provider "/nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so" refcount 1 valid 1
debug1: pkcs11_provider_unref: provider "/nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so" refcount 1
debug1: pkcs11_add_provider: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so returned no keys
debug3: pkcs11_add_provider: response 5
debug1: pkcs11_add_provider: no keys; terminate helper
debug3: helper_terminate: terminating helper for /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so; remaining 0 keys
debug1: read eof
...
debug1: No more authentication methods to try.
user@1.2.3.4: Permission denied (publickey).

realpath $(which ssh)
/nix/store/agnj8gz5q5rzj56qs6xck1sss1qg4k1s-openssh-10.2p1/bin/ssh

ssh -V
OpenSSH_10.2p1, OpenSSL 3.6.0 1 Oct 2025

sw_vers
ProductName:		macOS
ProductVersion:		26.5.1
BuildVersion:		25F80


OPENSC_DIR=$(dirname $(dirname $(realpath $(which pkcs11-tool))))
PKCS11_SO="$OPENSC_DIR/lib/pkcs11/opensc-pkcs11.so"
pkcs11-tool --module "$PKCS11_SO" --login -O
Using slot 0 with a present token (0x0)
[Reader: "ENTER PIN"]
Private Key Object; ...
...
(smartcard data)
...


OPENSC_DIR=$(dirname $(dirname $(realpath $(which pkcs11-tool))))
PKCS11_SO="$OPENSC_DIR/lib/pkcs11/opensc-pkcs11.so"
eval "$(ssh-agent -s -P "$PKCS11_SO")"
ssh-add -s "$PKCS11_SO"
Enter passphrase for PKCS#11:
Could not add card "/nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/pkcs11/opensc-pkcs11.so": agent refused operation



[Using SSH shipped with macOS (/usr/bin/ssh):]

/usr/bin/ssh -vvv server
debug1: OpenSSH_10.2p1, LibreSSL 3.3.6
...
debug1: Connection established.
debug3: pkcs11_init: called, interactive = 1
debug1: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so: manufacturerID <OpenSC Project> cryptokiVersion 2.20 libraryDescription <OpenSC smartcard framework> libraryVersion 0.26
debug1: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 0: label <... (PIN3)> manufacturerID <...> model <PKCS#15> serial <...> flags 0x50d
debug1: pkcs11_record_key: ... key: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 0 ...
debug2: pkcs11_fetch_keys: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 0: ...
debug1: have 1 keys
debug1: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 1: label <... (PIN2)> manufacturerID <...> model <PKCS#15> serial <...> flags 0x50d
debug1: pkcs11_record_key: ... key: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 1 ...
debug2: pkcs11_fetch_keys: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 1: ...
debug1: have 2 keys
debug1: pkcs11_record_key: ... key: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 1 ...
debug2: pkcs11_fetch_keys: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 1: ...
debug1: have 3 keys
debug1: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 2: label <... (PIN1)> manufacturerID <...> model <PKCS#15> serial <...> flags 0x50d
debug1: pkcs11_record_key: ... key: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 2 ...
debug2: pkcs11_fetch_keys: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 2: ...
debug1: have 4 keys
...
Deferring PIN entry to reader keypad.
...
Last login: Sun Jun  7 11:58:37 2026 from 4.3.2.1

/usr/bin/ssh -V
OpenSSH_10.2p1, LibreSSL 3.3.6



[Using another Mac (host 2) with nix-darwin, with also homebrew still installed:]

ssh -vvv server
debug1: OpenSSH_10.2p1, OpenSSL 3.6.0 1 Oct 2025
...
debug1: Connection established.
debug3: pkcs11_init: called, interactive = 1
debug1: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so: manufacturerID <OpenSC Project> cryptokiVersion 2.20 libraryDescription <OpenSC smartcard framework> libraryVersion 0.26
debug1: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 0: label <... (PIN3)> manufacturerID <...> model <PKCS#15> serial <...> flags 0x50d
debug1: pkcs11_record_key: ... key: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 0 ...
debug2: pkcs11_fetch_keys: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 0: ...
debug1: have 1 keys
debug1: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 1: label <... (PIN2)> manufacturerID <...> model <PKCS#15> serial <...> flags 0x50d
debug1: pkcs11_record_key: ... key: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 1 ...
debug2: pkcs11_fetch_keys: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 1: ...
debug1: have 2 keys
debug1: pkcs11_record_key: ... key: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 1 ...
debug2: pkcs11_fetch_keys: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 1: ...
debug1: have 3 keys
debug1: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 2: label <... (PIN1)> manufacturerID <...> model <PKCS#15> serial <...> flags 0x50d
debug1: pkcs11_record_key: ... key: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 2 ...
debug2: pkcs11_fetch_keys: provider /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so slot 2: ...
debug1: have 4 keys
...
Deferring PIN entry to reader keypad.
...
Last login: Sun Jun  7 12:40:07 2026 from 4.3.2.1

[Alternatively:]
/nix/store/adrvddmbdqmpaf2z662s8gsawcfhjzaz-openssh-10.2p1/bin/ssh -vvv server
...

realpath $(which ssh)
/nix/store/adrvddmbdqmpaf2z662s8gsawcfhjzaz-openssh-10.2p1/bin/ssh

ssh -V
OpenSSH_10.2p1, OpenSSL 3.6.0 1 Oct 2025

sw_vers
ProductName:		macOS
ProductVersion:		26.4.1
BuildVersion:		25E253



[Using exactly the same SSH (/nix/store/agnj8gz5q5rzj56qs6xck1sss1qg4k1s-openssh-10.2p1) on host 2 produces the same error:]

/nix/store/agnj8gz5q5rzj56qs6xck1sss1qg4k1s-openssh-10.2p1/bin/ssh -vvv server
debug1: OpenSSH_10.2p1, OpenSSL 3.6.0 1 Oct 2025
...
debug3: Started with: /nix/store/agnj8gz5q5rzj56qs6xck1sss1qg4k1s-openssh-10.2p1/bin/ssh -vvv server
...
debug1: Connection established.
debug3: pkcs11_start_helper: start helper for /nix/store/phgajadpq6vjj76q07ldy1ysm48p66gf-opensc-0.26.1/lib/opensc-pkcs11.so
...
pin required
...
debug1: No more authentication methods to try.
user@1.2.3.4: Permission denied (publickey).
```
### Additional context

_No response_

### System metadata
```
nix-shell --extra-experimental-features "nix-command flakes" -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.1`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `not found`
```
host 2:
```
nix-shell --extra-experimental-features "nix-command flakes" -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/qjz3g2pygchvpx3mrbvvmnwkg8az8ixa-nixpkgs-25.11/nixpkgs`
```
### Notify maintainers

openssh: @dasJ @helsinki-Jo @numinit @philiptaron @balsoft @infinisil @andir @pyrox0
opensc: @michaeladler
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
GitHub: https://github.com/NixOS/nixpkgs/issues/529117
