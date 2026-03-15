From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: easyaudiosync
Date: Sun, 15 Mar 2026 20:43:03 +0000
Message-ID: <500203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500203
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Add `pkgs.easyaudiosync` under your `environment.systemPackages` and rebuild

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/release-25.11/nixpkgs.easyaudiosync.x86_64-linux

### Relevant log output

```console
error: builder for '/nix/store/xifhcih3lmpn5wvx7a4spkq65x0cra1q-easyaudiosync-1.1.2.drv' failed with exit code 2;
       last 25 log lines:
       > In file included from /build/source/src/metadata.cpp:34:
       > /build/source/src/config.hpp:136:23: error: 'FF_PROFILE_AAC_LOW' was not declared in this scope; did you mean 'AV_PROFILE_AAC_LOW'?
       >   136 |         int profile = FF_PROFILE_AAC_LOW;
       >       |                       ^~~~~~~~~~~~~~~~~~
       >       |                       AV_PROFILE_AAC_LOW
       > In file included from /build/source/src/sync.cpp:20:
       > /build/source/src/config.hpp:136:23: error: 'FF_PROFILE_AAC_LOW' was not declared in this scope; did you mean 'AV_PROFILE_AAC_LOW'?
       >   136 |         int profile = FF_PROFILE_AAC_LOW;
       >       |                       ^~~~~~~~~~~~~~~~~~
       >       |                       AV_PROFILE_AAC_LOW
       > make[2]: *** [src/CMakeFiles/easyaudiosync.dir/build.make:224: src/CMakeFiles/easyaudiosync.dir/config.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > In file included from /build/source/src/main.cpp:29:
       > /build/source/src/config.hpp:136:23: error: 'FF_PROFILE_AAC_LOW' was not declared in this scope; did you mean 'AV_PROFILE_AAC_LOW'?
       >   136 |         int profile = FF_PROFILE_AAC_LOW;
       >       |                       ^~~~~~~~~~~~~~~~~~
       >       |                       AV_PROFILE_AAC_LOW
       > make[2]: *** [src/CMakeFiles/easyaudiosync.dir/build.make:196: src/CMakeFiles/easyaudiosync.dir/transcode.cpp.o] Error 1
       > make[2]: *** [src/CMakeFiles/easyaudiosync.dir/build.make:266: src/CMakeFiles/easyaudiosync.dir/about.cpp.o] Error 1
       > make[2]: *** [src/CMakeFiles/easyaudiosync.dir/build.make:252: src/CMakeFiles/easyaudiosync.dir/settings.cpp.o] Error 1
       > make[2]: *** [src/CMakeFiles/easyaudiosync.dir/build.make:182: src/CMakeFiles/easyaudiosync.dir/sync.cpp.o] Error 1
       > make[2]: *** [src/CMakeFiles/easyaudiosync.dir/build.make:210: src/CMakeFiles/easyaudiosync.dir/metadata.cpp.o] Error 1
       > make[2]: *** [src/CMakeFiles/easyaudiosync.dir/build.make:168: src/CMakeFiles/easyaudiosync.dir/main.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:144: src/CMakeFiles/easyaudiosync.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/xifhcih3lmpn5wvx7a4spkq65x0cra1q-easyaudiosync-1.1.2.drv'.
error: 1 dependencies of derivation '/nix/store/66mi1xsxz1bpkx6y9aanif83vi98cpdw-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kk23axk2xhk4pvl3ig1bvp9lfrls7pv5-easyaudiosync-1.1.2_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xwz47nr2ifsm50s2r1grmr44kzq2hwyi-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wmx33p4mkj80prnky6vjy2gx111n91sq-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dbvs5r19nx3n421b6h2rj3r69mjg6fhl-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3m4p1mxyxdrc7pqbqpp3r837la4ah8sn-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8lm8n9qn7rg7ivz7zm4y3jjd9bppgvwf-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hcxw1r4rr1wnvyd25wr1z6r3a4kv182i-system_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n1rl5h4w7yxqcibv7l0cifiyzwd1pdkw-man-cache.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dvv1kc363py9118xin8mfc0p7761q00y-nixos-system-NixMachine-25.11.20260306.71caefc.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."NixMachine".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

```
fetching path input 'path:/nix/store/arylzmnn080w2i8hi0x45pgkd3mmp53r-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.13-zen1, NixOS, 25.11 (Xantusia), 25.11.20260306.71caefc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/leha44581/.config/nix/nix.conf:/nix/store/fjkhr5kdp3lcb67jdwlh226mryahijls-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/fdsw4hps5hbbl1k2b0pxdj47pvza2a5j-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/0gjc3s1za2x3x77946v5y5ldg8anz47h-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/leha44581/.config/kdedefaults/nix/nix.conf:/nix/store/fjkhr5kdp3lcb67jdwlh226mryahijls-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/fdsw4hps5hbbl1k2b0pxdj47pvza2a5j-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/0gjc3s1za2x3x77946v5y5ldg8anz47h-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/leha44581/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/leha44581/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/leha44581/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/leha44581/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/leha44581/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/j23vzyvnkfqqmabdp076ipfl3man7r3c-lix-2.93.3/share`
 - nixpkgs: `/nix/store/arylzmnn080w2i8hi0x45pgkd3mmp53r-source`
```

### Notify maintainers

@matteo-pacini 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500203
