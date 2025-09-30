From: "masrlinu" <masrlinu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apx: fails to start, "One or more core components are not available."
Date: Tue, 30 Sep 2025 03:17:14 +0000
Message-ID: <445912.c3349785420@nixpkgs.nixlore.dev>
In-Reply-To: <445912@nixpkgs.nixlore.dev>
References: <445912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445912#issuecomment-3349785420
X-GitHub-Login: masrlinu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just fixed a bug. Here is my [current version](https://github.com/masrlinu/nixpkgs-apx/commit/67483001880cc85fa9d5a1e099dea9d2611552d5).

If I start it, I see all the default configurations and even my own added stack `mylocalubuntustack`:
```
[masr@nixos:~/prg/apx]$ nix-shell -p $(nix-build .)

[nix-shell:~/prg/apx]$ apx stacks list
Error: creating runtime static files directory "/nix/store/02hkqyr6klrvpp4c81izqqc2wca30p2k-apx-2.4.5/share/containers/storage/libpod": mkdir /nix/store/02hkqyr6klrvpp4c81izqqc2wca30p2k-apx-2.4.5/share/containers: read-only file system
 INFO  Found 8 stacks:
┼┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┄┄┄┼
┊ NAME               ┊ BASE                                             ┊ BUILT-IN ┊ PKGS ┊ PKG MANAGER ┊
┼┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┄┄┄┼
┊ mylocalubuntustack ┊ ubuntu:latest                                    ┊ yes      ┊ 0    ┊ apt         ┊
┼┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┄┄┄┼
┊ alpine             ┊ alpine:latest                                    ┊ yes      ┊ 0    ┊ apk         ┊
┼┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┄┄┄┼
┊ arch               ┊ ghcr.io/archlinux/archlinux:multilib-devel       ┊ yes      ┊ 0    ┊ pacman      ┊
┼┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┄┄┄┼
┊ fedora             ┊ fedora:latest                                    ┊ yes      ┊ 0    ┊ dnf         ┊
┼┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┄┄┄┼
┊ opensuse           ┊ registry.opensuse.org/opensuse/tumbleweed:latest ┊ yes      ┊ 0    ┊ zypper      ┊
┼┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┄┄┄┼
┊ ubuntu             ┊ ubuntu:latest                                    ┊ yes      ┊ 0    ┊ apt         ┊
┼┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┄┄┄┼
┊ vanilla-dev        ┊ ghcr.io/vanilla-os/dev:main                      ┊ yes      ┊ 0    ┊ apt         ┊
┼┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┄┄┄┼
┊ vanilla            ┊ ghcr.io/vanilla-os/pico:main                     ┊ yes      ┊ 0    ┊ apt         ┊
┼┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┼┄┄┄┄┄┄┼┄┄┄┄┄┄┄┄┄┄┄┄┄┼
```

But if I create a new subsystem, I get an error:
```
[nix-shell:~/prg/apx]$ apx subsystems new
Error: creating runtime static files directory "/nix/store/02hkqyr6klrvpp4c81izqqc2wca30p2k-apx-2.4.5/share/containers/storage/libpod": mkdir /nix/store/02hkqyr6klrvpp4c81izqqc2wca30p2k-apx-2.4.5/share/containers: read-only file system
 INFO  Choose a name:
test
 INFO  Available stacks:
1. mylocalubuntustack
2. alpine
3. arch
4. fedora
5. opensuse
6. ubuntu
7. vanilla-dev
8. vanilla
 INFO  Select a stack [1-8]:
6
Error: creating runtime static files directory "/nix/store/02hkqyr6klrvpp4c81izqqc2wca30p2k-apx-2.4.5/share/containers/storage/libpod": mkdir /nix/store/02hkqyr6klrvpp4c81izqqc2wca30p2k-apx-2.4.5/share/containers: read-only file system
▀  Creating subsystem 'test' with stack 'ubuntu'… (0s)Error: creating runtime static files directory "/nix/store/02hkqyr6klrvpp4c81izqqc2wca30p2k-apx-2.4.5/share/containers/storage/libpod": mkdir /nix/store/02hkqyr6klrvpp4c81izqqc2wca30p2k-apx-2.4.5/share/containers: read-only file system
Error: exit status 125
Usage:
  apx subsystems new [flags]

Flags:
  -h, --help           help for new
  -H, --home string    The custom home directory of the subsystem.
  -i, --init           Use systemd inside the subsystem.
  -n, --name string    The name of the subsystem.
  -s, --stack string   The stack to use.

  ERROR   exit status 125                                                                                     
```

The reason is that podman tries to save its files at `/nix/store/.../share/containers/storage/libpod`.

How can I change this to the home directory of the user in my [package.nix](https://github.com/masrlinu/nixpkgs-apx/blob/67483001880cc85fa9d5a1e099dea9d2611552d5/pkgs/by-name/ap/apx/package.nix)?
