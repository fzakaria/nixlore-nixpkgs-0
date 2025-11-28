From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: olive-editor
Date: Fri, 28 Nov 2025 09:52:15 +0000
Message-ID: <465896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465896
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

I updated and rebuilt to latest version.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/314588852

### Relevant log output
```console
• Updated input 'home-manager':
    'github:nix-community/home-manager/04c27d743d069cad58f9707ee8e165c471b1c7cd' (2025-11-23)
  → 'github:nix-community/home-manager/86ff0ef506c209bb397849706e85cc3a913cb577' (2025-11-28)
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/117cc7f94e8072499b0a7aa4c52084fa4e11cc9b' (2025-11-20)
  → 'github:nixos/nixpkgs/2fad6eac6077f03fe109c4d4eb171cf96791faa4' (2025-11-27)
• Updated input 'spicetify-nix':
    'github:Gerg-L/spicetify-nix/ca2ce884882a9a96fa996823b99247a55efb9567' (2025-11-22)
  → 'github:Gerg-L/spicetify-nix/89cd40c646ec5b12e5c20c0e18f082e7629d4819' (2025-11-24)
building the system configuration...
error: builder for '/nix/store/mcd71wdiycf226n78fqh4ih8bnjihw5l-olive-editor-0.1.2-unstable-2023-06-12.drv' failed with exit code 2;
       last 25 log lines:
       >   338 |     template <typename T, if_floating_point<T> = true>
       >       |                                                  ^~~~
       > /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtCore/qstring.h:344:27: note: candidate: 'template<class T, typename std::enable_if<std::conjunction<std::negation<QtPrivate::treat_as_integral_arg<typename std::remove_cv< <template-parameter-1-1> >::type> >, std::is_convertible<T, QAnyStringView> >::value, bool>::type <anonymous> > QString QString::arg(const T&, int, QChar) const'
       >   344 |     [[nodiscard]] QString arg(const T &a, int fieldWidth = 0, QChar fillChar = u' ') const
       >       |                           ^~~
       > /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtCore/qstring.h:344:27: note:   template argument deduction/substitution failed:
       > /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtCore/qstring.h:343:47: error: no type named 'type' in 'struct std::enable_if<false, bool>'
       >   343 |     template <typename T, if_string_like<T> = true>
       >       |                                               ^~~~
       > /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtCore/qstring.h:364:5: note: candidate: 'template<class ... Args> typename std::enable_if<((sizeof... (Args) >= 2) && conjunction_v<std::conjunction<std::negation<QtPrivate::treat_as_integral_arg<typename std::remove_cv<Args>::type> >, std::is_convertible<Args, QAnyStringView> >...>), QString>::type QString::arg(Args&& ...) const'
       >   364 |     arg(Args &&...args) const
       >       |     ^~~
       > /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtCore/qstring.h:364:5: note:   template argument deduction/substitution failed:
       > /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtCore/qstring.h: In substitution of 'template<class ... Args> typename std::enable_if<((sizeof... (Args) >= 2) && conjunction_v<std::conjunction<std::negation<QtPrivate::treat_as_integral_arg<typename std::remove_cv<Args>::type> >, std::is_convertible<Args, QAnyStringView> >...>), QString>::type QString::arg(Args&& ...) const [with Args = {olive::core::PixelFormat&, int, int}]':
       > /build/source/app/render/videoparams.cpp:229:74:   required from here
       >   229 |   return QCoreApplication::translate("VideoParams", "Unknown (0x%1)").arg(format, 0, 16);
       >       |          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
       > /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtCore/qstring.h:364:5: error: no type named 'type' in 'struct std::enable_if<false, QString>'
       >   364 |     arg(Args &&...args) const
       >       |     ^~~
       > [ 66%] Building CXX object app/CMakeFiles/libolive-editor.dir/task/export/export.cpp.o
       > make[2]: *** [app/CMakeFiles/libolive-editor.dir/build.make:4399: app/CMakeFiles/libolive-editor.dir/render/videoparams.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:4762: app/CMakeFiles/libolive-editor.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/mcd71wdiycf226n78fqh4ih8bnjihw5l-olive-editor-0.1.2-unstable-2023-06-12.drv'.
error: 1 dependencies of derivation '/nix/store/xqh31sfhi04vcsmnqd0z8207rx61yxm9-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/44nygg3i9dqvq68hzk21g43hiqxxlkqf-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qfr5r1f15j73m5zlsjs22qgdgw1an4c5-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ybdayqhia7zfgppzddki2jzmz8vgsvck-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qn5clqsc3hm4x0cz3zbnbvqm5yr21yhn-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gd2yrycccfr8xyma175jlajkvgg5vah5-nixos-system-nixos-26.05.20251127.2fad6ea.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/bs/.config/nixos-config/#nixosConfigurations."nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
### Additional context

The error log was too big, will send it as a file.

Ugh this package keeps breaking in different ways:/

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 25.11 (Xantusia), 25.11.20251120.117cc7f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/bs/.config/nix/nix.conf:/nix/store/xkviv7b6jjk3lx83xbixcvfqnf3ywbm2-plasma-workspace-6.5.3/etc/xdg/nix/nix.conf:/nix/store/ibmaizy96v2gl9fqc2hmdafin7xhx64y-kglobalacceld-6.5.3/etc/xdg/nix/nix.conf:/nix/store/36y5iwi59cif5y984xmhniggm8kiq0g6-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/bs/.config/kdedefaults/nix/nix.conf:/nix/store/xkviv7b6jjk3lx83xbixcvfqnf3ywbm2-plasma-workspace-6.5.3/etc/xdg/nix/nix.conf:/nix/store/ibmaizy96v2gl9fqc2hmdafin7xhx64y-kglobalacceld-6.5.3/etc/xdg/nix/nix.conf:/nix/store/36y5iwi59cif5y984xmhniggm8kiq0g6-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/bs/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/bs/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/bs/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/bs/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/i6lm069c9din9v4ry6szspx5zrn0qzhv-lix-2.93.3/share`
 - nixpkgs: `/nix/store/qkph2sflcz4i39krcsk6zjk16jr9w3s4-source`

### Notify maintainers

@balsoft

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465896
