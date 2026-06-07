From: "blurrq" <blurrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flake-based nix build error in python3.12-doc blocks build even with --keep-going
Date: Sun, 07 Jun 2026 09:36:39 +0000
Message-ID: <529084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529084
X-GitHub-Login: blurrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am building a flake-based NixOS system with:
```
nix build /etc/nixos/#nixosConfigurations.nixosHome.config.system.build.toplevel --no-link --keep-going
```
This is switch from 25.11 on 26.05 nixpkgs.
During the build, python3.12-3.12.13-doc.drv fails inside Sphinx/docutils with a TypeError.
```
kdeplasma-addons> making symlink relative: /nix/store/62b9gk0dp1bn75viwn20hjyfjgc1yngh-kdeplasma-addons-6.6.5-debug/lib/debug/org.kde.plasma.comic.so
kdeplasma-addons> Running phase: installCheckPhase
kdeplasma-addons> no Makefile or custom installCheckPhase, doing nothing
kdeplasma-addons> Running qmlLintCheck
kdeplasma-addons> Running phase: postPatchMkspecs
┏━ 6 Errors:
 ⋮
┃        >         ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
┃        >                              node, match_titles)
┃        >                              ^^^^^^^^^^^^^^^^^^^
┃        >       File "/nix/store/s1fya244ggpq1jhy8cx4ybk2favrn521-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 215, in run
┃        >         results = StateMachineWS.run(self, input_lines, input_offset)
┃        >       File "/nix/store/s1fya244ggpq1jhy8cx4ybk2favrn521-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/statemachine.py", line 234, in run
┃        >         context, next_state, result = self.check_line(
┃        >                                       ~~~~~~~~~~~~~~~^
┃        >             context, state, transitions)
┃        >             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
┃        >       File "/nix/store/s1fya244ggpq1jhy8cx4ybk2favrn521-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/statemachine.py", line 446, in check_line
┃        >         return method(match, context, next_state)
┃        >       File "/nix/store/s1fya244ggpq1jhy8cx4ybk2favrn521-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 1409, in enumerator
┃        >         format, sequence, text, ordinal = self.parse_enumerator(match)
┃        >                                           ~~~~~~~~~~~~~~~~~~~~~^^^^^^^
┃        >       File "/nix/store/s1fya244ggpq1jhy8cx4ybk2favrn521-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 1494, in parse_enumerator
┃        >         ordinal = int(self.enum.converters[sequence](text))
┃        >     TypeError: int() argument must be a string, a bytes-like object or a real number, not 'NoneType'
┃        >
┃        >
┃        > The full traceback has been saved in:
┃        > /build/sphinx-err-rjopwnj6.log
┃        >
┃        > To report this error to the developers, please open an issue at <https://github.com/sphinx-doc/sphinx/issues/>. Thanks!
┃        > Please also report this if it was a user error, so that a better error message can be provided next time.
┃        For full logs, run:
┃          nix log /nix/store/i99b9ai081igykh4wwjr464258nl95k1-python3.12-3.12.13-doc.drv
┣━ Dependency Graph:
┃             ┌─ ↓ ⏵ linux-firmware-20260519-zstd ⏱ 14h25m27s
┃          ┌─ ⏸ firmware
┃       ┌─ ⏸ etc-modprobe.d-firmware.conf
┃       │     ┌─ ↓ ⏵ plantuml-1.2026.3 ⏱ 13h14m32s
┃       │  ┌─ ⏸ unit-nixKroki.service
┃       │  │                    ┌─ ↓ ⏵ firefox-151.0.2.source.tar.xz ⏱ 14h26m49s
┃       │  │                 ┌─ ⏸ firefox-unwrapped-151.0.2
┃       │  │              ┌─ ⏸ firefox-151.0.2
┃       │  │           ┌─ ⏸ home-manager-path
┃       │  │        ┌─ ⏸ hm_fontconfigconf.d10hmfonts.conf
┃       │  │     ┌─ ⏸ home-manager-files
┃       │  │  ┌─ ⏸ home-manager-generation
┃       │  ├─ ⏸ unit-home-manager-ozumr.service
┃       │  │                 ┌─ ↓ ⏵ source.tar.zstd ⏱ 14h15m26s
┃       │  │              ┌─ ⏸ chromium-unwrapped-148.0.7778.215
┃       │  │           ┌─ ⏸ chromium-148.0.7778.215
┃       │  │           │     ┌─ ⏵ sdl3-3.4.8 (checkPhase) ⏱ 12h47m5s
┃       │  │           │  ┌─ ⏸ freerdp-3.26.0
┃       │  │           ├─ ⏸ krdp-6.6.5
┃       │  │           ├─ ⏵ python3.12-3.12.13-doc (buildSphinxPhase) ⏱ 13h43m12s
┃       │  │        ┌─ ⏸ system-path
┃       │  │     ┌─ ⏸ dbus-1
┃       │  │  ┌─ ⏸ X-Restart-Triggers-dbus-broker
┃       │  ├─ ⏸ unit-dbus-broker.service
┃       ├─ ⏸ system-units
┃    ┌─ ⏸ etc
┃ ┌─ ⏸ activate
┃ ⏸ nixos-system-nixosHome-26.05.20260603.6b31628
┣━━━ Builds              │ Downloads           │ Host
┃    ⏵ 2 │ ✔ 1494 │      │     │        │      │ localhost
┃        │        │      │ ↓ 5 │ ↓ 4298 │      │ https://cache.nixos.org
┗━ ∑ ⏵ 2 │ ✔ 1494 │ ⏸ 55 │ ↓ 5 │ ↓ 4298 │ ⏸ 11 │ ⏱ 14h27m29s
```
i check https://search.nixos.org/packages and here on 26.05 312Packages doesn't exist, so this is deprecated scope for now?

Even if it deprecated scope, my issue for now  is not that docutils is not built. This is not a request to fix the Python/docutils build itself. My issue is that other packages have not been built for 14 hours after this one failed. I have the --keep-going flag, which means other builds must proceed after a failure, and this worked this way before.

i re-check this and start build again after fail
```
qmplay2-qt6> [18/355] Automatic MOC for target libqmplay2
sdl3> -- Looking for math.h - found
sdl3> -- Looking for memory.h
sdl3> -- Looking for memory.h - found
sdl3> -- Looking for signal.h
sdl3> -- Looking for signal.h - found
sdl3> -- Looking for stdarg.h
sdl3> -- Looking for stdarg.h - found
sdl3> -- Looking for stdbool.h
error: Cannot build '/nix/store/i99b9ai081igykh4wwjr464258nl95k1-python3.12-3.12.13-doc.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/3gwj8amzqnkxzd6r11890822ii9hlb5w-python3.12-3.12.13-doc
       Last 25 log lines:
       >         ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >                              node, match_titles)
       >                              ^^^^^^^^^^^^^^^^^^^
       >       File "/nix/store/s1fya244ggpq1jhy8cx4ybk2favrn521-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 215, in run
       >         results = StateMachineWS.run(self, input_lines, input_offset)
       >       File "/nix/store/s1fya244ggpq1jhy8cx4ybk2favrn521-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/statemachine.py", line 234, in run
       >         context, next_state, result = self.check_line(
       >                                       ~~~~~~~~~~~~~~~^
       >             context, state, transitions)
       >             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >       File "/nix/store/s1fya244ggpq1jhy8cx4ybk2favrn521-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/statemachine.py", line 446, in check_line
       >         return method(match, context, next_state)
       >       File "/nix/store/s1fya244ggpq1jhy8cx4ybk2favrn521-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 1409, in enumerator
       >         format, sequence, text, ordinal = self.parse_enumerator(match)
       >                                           ~~~~~~~~~~~~~~~~~~~~~^^^^^^^
       >       File "/nix/store/s1fya244ggpq1jhy8cx4ybk2favrn521-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 1494, in parse_enumerator
       >         ordinal = int(self.enum.converters[sequence](text))
       >     TypeError: int() argument must be a string, a bytes-like object or a real number, not 'NoneType'
       >
       >
       > The full traceback has been saved in:
       > /build/sphinx-err-w482hpl6.log
       >
       > To report this error to the developers, please open an issue at <https://github.com/sphinx-doc/sphinx/issues/>. Thanks!
       > Please also report this if it was a user error, so that a better error message can be provided next time.
       For full logs, run:
         nix log /nix/store/i99b9ai081igykh4wwjr464258nl95k1-python3.12-3.12.13-doc.drv
┏━ 1 Errors:
 ⋮
┃        >         return method(match, context, next_state)
┃        >       File "/nix/store/s1fya244ggpq1jhy8cx4ybk2favrn521-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 1409, in enumerator
┃        >         format, sequence, text, ordinal = self.parse_enumerator(match)
┃        >                                           ~~~~~~~~~~~~~~~~~~~~~^^^^^^^
┃        >       File "/nix/store/s1fya244ggpq1jhy8cx4ybk2favrn521-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 1494, in parse_enumerator
┃        >         ordinal = int(self.enum.converters[sequence](text))
┃        >     TypeError: int() argument must be a string, a bytes-like object or a real number, not 'NoneType'
┃        >
┃        >
┃        > The full traceback has been saved in:
┃        > /build/sphinx-err-w482hpl6.log
┃        >
┃        > To report this error to the developers, please open an issue at <https://github.com/sphinx-doc/sphinx/issues/>. Thanks!
┃        > Please also report this if it was a user error, so that a better error message can be provided next time.
┃        For full logs, run:
┃          nix log /nix/store/i99b9ai081igykh4wwjr464258nl95k1-python3.12-3.12.13-doc.drv
┣━ Dependency Graph:
┃             ┌─ ↓ ⏵ linux-firmware-20260519-zstd ⏱ 1m32s
┃          ┌─ ⏸ firmware
┃       ┌─ ⏸ etc-modprobe.d-firmware.conf
┃       │                 ┌─ ↓ ⏵ firefox-151.0.2.source.tar.xz ⏱ 1m31s
┃       │              ┌─ ⏸ firefox-unwrapped-151.0.2
┃       │           ┌─ ⏸ firefox-151.0.2
┃       │           │     ┌─ ⏵ source ⏱ 1m31s (∅ 51s)
┃       │           │  ┌─ ⏸ zen-twilight-bin-unwrapped-1.21t
┃       │           ├─ ⏸ zen-twilight-1.21t
┃       │        ┌─ ⏸ home-manager-path
┃       │     ┌─ ⏸ home-manager-generation
┃       │  ┌─ ⏸ unit-home-manager-ozumr.service
┃       │  │           ┌─ ↓ ⏵ source.tar.zstd ⏱ 1m31s
┃       │  │        ┌─ ⏸ chromium-unwrapped-148.0.7778.215
┃       │  │     ┌─ ⏸ chromium-148.0.7778.215
┃       │  │     │     ┌─ ⏵ sdl3-3.4.8 (configurePhase) ⏱ 1m31s (∅ 4m31s)
┃       │  │     │  ┌─ ⏸ freerdp-3.26.0
┃       │  │     ├─ ⏸ krdp-6.6.5
┃       │  │     ├─ ⏵ qmplay2-qt6-25.09.11 (buildPhase) ⏱ 1m31s (∅ 9m30s)
┃       │  │     ├─ ⏵ python3.12-3.12.13-doc (buildSphinxPhase) ⏱ 1m32s
┃       │  │  ┌─ ⏸ system-path
┃       │  ├─ ⏸ unit-accounts-daemon.service
┃       ├─ ⏸ system-units
┃    ┌─ ⏸ etc
┃ ┌─ ⏸ activate
┃ ⏸ nixos-system-nixosHome-26.05.20260603.6b31628
┣━━━ Builds           │ Downloads        │ Host
┃    ⏵ 4 │ ✔ 1 │      │     │     │      │ localhost
┃        │     │      │ ↓ 4 │ ↓ 1 │      │ https://cache.nixos.org
┗━ ∑ ⏵ 4 │ ✔ 1 │ ⏸ 39 │ ↓ 4 │ ↓ 1 │ ⏸ 10 │ ⏱ 1m59s
```
this is again not builds after fail, even downloads stuck, but now i remove python packages from build and its building as needed now.
```
zen-twilight-bin-unwrapped>                           PosixPath('/nix/store/19ird1a31plmgjhppsqww9xs8z4wzlqr-libva-2.23.0/lib'),
zen-twilight-bin-unwrapped>                           PosixPath('/nix/store/k0mncnynr1dljv26jabaagyd3fspkzc8-pciutils-3.15.0/lib'),
zen-twilight-bin-unwrapped>                           PosixPath('/nix/store/dpi7sgi4dmnddwjwdi57d8x06sx49vkn-libglvnd-1.7.0/lib')],
zen-twilight-bin-unwrapped>  'structured_logs': False}
qmplay2-qt6> [160/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/load_dsm.cpp.o
qmplay2-qt6> [161/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/load_far.cpp.o
qmplay2-qt6> [162/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/load_dmf.cpp.o
sdl3> -- Looking for rindex - found
sdl3> -- Looking for round
qmplay2-qt6> [163/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/fastmix.cpp.o
qmplay2-qt6> [164/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/load_it.cpp.o
qmplay2-qt6> [165/355] Building CXX object src/qmplay2/CMakeFiles/libqmplay2.dir/vulkan/VulkanBufferPool.cpp.o
qmplay2-qt6> [166/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/load_mdl.cpp.o
qmplay2-qt6> [167/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/load_med.cpp.o
sdl3> -- Looking for round - found
sdl3> -- Looking for roundf
qmplay2-qt6> [168/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/load_mtm.cpp.o
qmplay2-qt6> [169/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/load_mt2.cpp.o
qmplay2-qt6> [170/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/load_mod.cpp.o
qmplay2-qt6> [171/355] Building CXX object src/modules/Inputs/CMakeFiles/Inputs.dir/Rayman2.cpp.o
qmplay2-qt6> [172/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/load_psm.cpp.o
qmplay2-qt6> [173/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/load_okt.cpp.o
qmplay2-qt6> [174/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/load_ptm.cpp.o
qmplay2-qt6> [175/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/load_sfx.cpp.o
qmplay2-qt6> [176/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/load_umx.cpp.o
sdl3> -- Looking for roundf - found
sdl3> -- Looking for scalbn
qmplay2-qt6> [177/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/load_stm.cpp.o
qmplay2-qt6> [178/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/Modplug.cpp.o
qmplay2-qt6> [179/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/load_s3m.cpp.o
qmplay2-qt6> [180/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/load_ult.cpp.o
qmplay2-qt6> [181/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/Modplug_autogen/EWIEGA46WW/qrc_icons.cpp.o
qmplay2-qt6> [182/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/mmcmp.cpp.o
qmplay2-qt6> [183/355] Building CXX object src/qmplay2/CMakeFiles/libqmplay2.dir/vulkan/VulkanImagePool.cpp.o
qmplay2-qt6> [184/355] Building CXX object src/qmplay2/CMakeFiles/libqmplay2.dir/vulkan/VulkanHWInterop.cpp.o
qmplay2-qt6> [185/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/load_xm.cpp.o
qmplay2-qt6> [186/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/snd_dsp.cpp.o
qmplay2-qt6> [187/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/snd_flt.cpp.o
qmplay2-qt6> [188/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/sndmix.cpp.o
qmplay2-qt6> [189/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/load_j2b.cpp.o
qmplay2-qt6> [190/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/MPDemux.cpp.o
sdl3> -- Looking for scalbn - found
sdl3> -- Looking for scalbnf
qmplay2-qt6> [191/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/sndfile.cpp.o
qmplay2-qt6> [192/355] Building CXX object src/modules/Modplug/CMakeFiles/Modplug.dir/libmodplug/snd_fx.cpp.o
sdl3> -- Looking for scalbnf - found
sdl3> -- Looking for setenv
┏━ Dependency Graph:
┃             ┌─ ↓ ⏵ linux-firmware-20260519-zstd ⏱ 34s
┃          ┌─ ⏸ firmware
┃       ┌─ ⏸ etc-modprobe.d-firmware.conf
┃       │                 ┌─ ↓ ⏵ firefox-151.0.2.source.tar.xz ⏱ 34s
┃       │              ┌─ ⏸ firefox-unwrapped-151.0.2
┃       │           ┌─ ⏸ firefox-151.0.2
┃       │           │  ┌─ ⏵ zen-twilight-bin-unwrapped-1.21t (fixupPhase) ⏱ 7s (∅ 13s)
┃       │           ├─ ⏸ zen-twilight-1.21t
┃       │        ┌─ ⏸ home-manager-path
┃       │     ┌─ ⏸ home-manager-generation
┃       │  ┌─ ⏸ unit-home-manager-ozumr.service
┃       │  │                 ┌─ ↓ ⏵ source.tar.zstd ⏱ 34s
┃       │  │              ┌─ ⏸ chromium-unwrapped-148.0.7778.215
┃       │  │           ┌─ ⏸ chromium-148.0.7778.215
┃       │  │           │     ┌─ ⏵ sdl3-3.4.8 (configurePhase) ⏱ 34s (∅ 4m31s)
┃       │  │           │  ┌─ ⏸ freerdp-3.26.0
┃       │  │           ├─ ⏸ krdp-6.6.5
┃       │  │           ├─ ⏵ qmplay2-qt6-25.09.11 (buildPhase) ⏱ 34s (∅ 9m30s)
┃       │  │        ┌─ ⏸ system-path
┃       │  │     ┌─ ⏸ dbus-1
┃       │  │  ┌─ ⏸ X-Restart-Triggers-dbus-broker
┃       │  ├─ ⏸ unit-dbus-broker.service
┃       ├─ ⏸ system-units
┃    ┌─ ⏸ etc
┃ ┌─ ⏸ activate
┃ ⏸ nixos-system-nixosHome-26.05.20260603.6b31628
┣━━━ Builds           │ Downloads
┗━ ∑ ⏵ 3 │ ✔ 3 │ ⏸ 37 │ ↓ 4 │ ↓ 0 │ ⏸ 10 │ ⏱ 54s
```
```
        nix = {
          enable = true;
          package = pkgs.nixVersions.stable;
          nrBuildUsers = 32;
          settings = {
            download-buffer-size = 1073741824; # 1G
            max-substitution-jobs = 32; # download
            max-jobs = "auto"; # parallel builds
            cores = 0; # cores for each build # auto check
            trusted-users = [ "root" "@wheel" ];
            experimental-features = [ "nix-command" "flakes" ];
            "use-xdg-base-directories" = true;
            keep-derivations = true;
            keep-outputs = true;

            substituters = [ "https://cache.nixos.org" /*cachix.org*/ ];
            trusted-public-keys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
            trusted-substituters = [ "https://cache.nixos.org/" ];
            require-sigs = true;
            allowed-uris = [ ];
          };

          distributedBuilds = false;
          buildMachines = [ ];
        };

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.28, NixOS, 25.11 (Xantusia), 25.11.20260510.8fd9daa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - nixpkgs: `/nix/store/43jk2n1njqk5hqb043r6rhjriav6fyb2-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529084
