From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lima: fails to find virtiofsd on NixOS
Date: Fri, 21 Aug 2026 18:54:40 +0000
Message-ID: <555161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555161
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When Lima virtual machines are configured to use `virtiofs` mounts instead of the painfully slow `9p` mounts:

`mountType: virtiofs`

They error out with this message:
```
INFO[0001] Starting the instance "default" with internal VM driver "qemu" 
INFO[0001] [hostagent] hostagent socket created at /home/donn/.lima/default/ha.sock 
INFO[0001] [hostagent] Using system firmware (`/nix/store/8nbj3mcy13bdj32x6q0ngyffqxgncy32-qemu-10.2.4/share/qemu/edk2-x86_64-code.fd`) 
FATA[0002] exiting, status={Running:false Degraded:false Exiting:true Errors:[] SSHLocalPort:0 CloudInitProgress:<nil> PortForward:<nil> Vsock:<nil>} (hint: see "/home/donn/.lima/default/ha.stderr.log")
```
This is despite `virtiofsd` being in `environment.systemPackages`. This is because, Lima, of course, hard-codes the relevant path: https://github.com/lima-vm/lima/blob/183a60d721bf9cd969f366301bf90710b8c6a28e/pkg/driver/qemu/qemu.go#L1039

### Steps to reproduce
```
limactl create --name=test --set='.mountType = "virtiofs"'
limactl start test
tail /home/$USER/.lima/test/ha.stderr.log
```
### Expected behaviour

It should probably be patched to find virtiofsd. I am unsure of which strategy to use here if I were to make a PR, I worked around the issue altogether with this hack:
```nix
  (pkgs': pkgs: lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
      lima = pkgs.lima.overrideAttrs(attrs': attrs: {
        postPatch = attrs.postPatch + ''
          sed -i -e 's/FindVirtiofsd/FindVirtiofsd_bak/' pkg/driver/qemu/qemu.go
          cat <<EOF >> pkg/driver/qemu/qemu.go
          func FindVirtiofsd(ctx context.Context, qemuExe string) (string, error) {
            return "${lib.getBin pkgs.virtiofsd}/bin/virtiofsd", nil
          }
          EOF
        '';
      });
    })
```
### Screenshots

_No response_

### Relevant log output
```console
{"level":"debug","msg":"firmware candidates = [/home/donn/.local/share/qemu/edk2-x86_64-code.fd /nix/store/8nbj3mcy13bdj32x6q0ngyffqxgncy32-qemu-10.2.4/share/qemu/edk2-x86_64-code.fd /nix/store/8nbj3mcy13bdj32x6q0ngyffqxgncy32-qemu-10.2.4/bin/share/edk2-x86_64-code.fd /usr/share/edk2/x64/OVMF_CODE.4m.fd /usr/share/OVMF/OVMF_CODE.fd /usr/share/OVMF/OVMF_CODE_4M.fd /usr/share/edk2/ovmf/OVMF_CODE.fd /usr/share/qemu/ovmf-x86_64.bin /usr/share/qemu/ovmf-x86_64-4m.bin]","time":"2026-08-21T21:42:15+03:00"}
{"level":"info","msg":"Using system firmware (`/nix/store/8nbj3mcy13bdj32x6q0ngyffqxgncy32-qemu-10.2.4/share/qemu/edk2-x86_64-code.fd`)","time":"2026-08-21T21:42:15+03:00"}
{"level":"debug","msg":"Checking vhost directory /home/donn/.local/share/qemu/vhost-user","time":"2026-08-21T21:42:15+03:00"}
{"level":"debug","msg":"Failed to list vhost directory: open /home/donn/.local/share/qemu/vhost-user: no such file or directory","time":"2026-08-21T21:42:15+03:00"}
{"level":"debug","msg":"Checking vhost directory /nix/store/8nbj3mcy13bdj32x6q0ngyffqxgncy32-qemu-10.2.4/share/qemu/vhost-user","time":"2026-08-21T21:42:15+03:00"}
{"level":"debug","msg":"Checking vhost vhostCfg 50-qemu-gpu.json","time":"2026-08-21T21:42:15+03:00"}
{"level":"debug","msg":"{gpu /nix/store/8nbj3mcy13bdj32x6q0ngyffqxgncy32-qemu-10.2.4/libexec/vhost-user-gpu}","time":"2026-08-21T21:42:15+03:00"}
{"level":"debug","msg":"Checking vhost directory /usr/share/qemu/vhost-user","time":"2026-08-21T21:42:15+03:00"}
{"level":"debug","msg":"Failed to list vhost directory: open /usr/share/qemu/vhost-user: no such file or directory","time":"2026-08-21T21:42:15+03:00"}
{"level":"fatal","msg":"failed to locate virtiofsd","time":"2026-08-21T21:42:15+03:00"}
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.45, NixOS, 26.05 (Yarara), 26.05.20260820.5880666`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/donn/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/donn/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/donn/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/donn/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/ap9sczp831xjil8h1nj6rn482v40zmzs-gnome-settings-daemon-50.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/w6xv6sb2ka8lwam3maix6gf7kr0za92l-lix-2.94.2/share`
 - nixpkgs: `/nix/store/yksqyaznir5maq7m4npq20ajrkf76jkb-source`

### Notify maintainers

@voanhduy1512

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
GitHub: https://github.com/NixOS/nixpkgs/issues/555161
