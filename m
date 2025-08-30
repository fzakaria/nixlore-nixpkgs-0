From: "Ch1keen" <Ch1keen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] volanta: 1.12.0 -> 1.12.4
Date: Sat, 30 Aug 2025 09:21:47 +0000
Message-ID: <438492.c3239143664@nixpkgs.nixlore.dev>
In-Reply-To: <438492@nixpkgs.nixlore.dev>
References: <438492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438492#issuecomment-3239143664
X-GitHub-Login: Ch1keen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! I tried to build it, and I found that it requires extra privileges to run `volanta`.

```
bwrap: setting up uid map: Permission denied
```

The `volanta` binary is owned by root.

```
$ ls -l result/bin/volanta
-r-xr-xr-x 1 root root 312  1월  1  1970 result/bin/volanta
```

Note: It was fine in NixOS, but it was only happened my Ubuntu machine.

## Detail

### Tested machine

I installed Nix on Ubuntu 24.04 LTS.

```
$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0-27-generic, Ubuntu, 24.04.3 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/cn60x526nrz6cwa9rwpddk6za99czbfl-nixpkgs/nixpkgs`
```

I ran `nix-collect-garbage` and `nix-channel --update` before building.

### How to Reproduce

I cloned your repository to my local machine. I could not use `nixpkgs-review`.

```sh
git clone https://github.com/kyehn/nixpkgs -b volanta --depth=1
```

I run `nix build` to see if I can build it in my machine. There was no error during the build.

```
nix build -L --impure .#volanta
```

When I tried to run `volanta`, it failed.

```
$ ./result/bin/volanta
bwrap: setting up uid map: Permission denied
```

### Full log

```
volanta> 
volanta> trying https://cdn.volanta.app/software/volanta-app/1.12.4-e745115c/volanta-1.12.4.AppImage
volanta>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
volanta>                                  Dload  Upload   Total   Spent    Left  Speed
volanta> 100  128M  100  128M    0     0  21.8M      0  0:00:05  0:00:05 --:--:-- 26.8M
appimage-exec.sh> Running phase: patchPhase
appimage-exec.sh> Running phase: updateAutotoolsGnuConfigScriptsPhase
appimage-exec.sh> Running phase: configurePhase
appimage-exec.sh> no configure script, doing nothing
appimage-exec.sh> Running phase: buildPhase
appimage-exec.sh> Running phase: checkPhase
appimage-exec.sh> Running phase: installPhase
appimage-exec.sh> no Makefile or custom installPhase, doing nothing
appimage-exec.sh> Running phase: fixupPhase
appimage-exec.sh> shrinking RPATHs of ELF executables and libraries in /nix/store/frxq2axsaqz892pq6dm8fsfk9a81y004-appimage-exec.sh
appimage-exec.sh> checking for references to /build/ in /nix/store/frxq2axsaqz892pq6dm8fsfk9a81y004-appimage-exec.sh...
appimage-exec.sh> patching script interpreter paths in /nix/store/frxq2axsaqz892pq6dm8fsfk9a81y004-appimage-exec.sh
volanta> Uncompress g7j4c0ivw3y8zdlz6cr397fxw5aysmbs-volanta-1.12.4.AppImage of type 02 @ offset 188392
volanta> 
volanta> g7j4c0ivw3y8zdlz6cr397fxw5aysmbs-volanta-1.12.4.AppImage is now installed in /nix/store/dqkqzij1s2p3rpkyxjxs688xiis2a5al-volanta-1.12.4-extracted
volanta> structuredAttrs is enabled
volanta> Warning: Schema ?org.gnome.system.locale? has path ?/system/locale/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
volanta> Warning: Schema ?org.gnome.system.proxy? has path ?/system/proxy/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
volanta> Warning: Schema ?org.gnome.system.proxy.http? has path ?/system/proxy/http/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
volanta> Warning: Schema ?org.gnome.system.proxy.https? has path ?/system/proxy/https/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
volanta> Warning: Schema ?org.gnome.system.proxy.ftp? has path ?/system/proxy/ftp/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
volanta> Warning: Schema ?org.gnome.system.proxy.socks? has path ?/system/proxy/socks/?.  Paths starting with ?/apps/?, ?/desktop/? or ?/system/? are deprecated.
```
