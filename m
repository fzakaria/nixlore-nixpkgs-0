From: "tristanbeedell" <tristanbeedell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: surge
Date: Sun, 21 Jun 2026 10:59:47 +0000
Message-ID: <533882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533882
X-GitHub-Login: tristanbeedell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

`nix build github:nixos/nixpkgs/nixos-26.05#surge`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/331421173

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/akn270mpv7sh79zcyjy4ly1rwi0vsbib-SurgeSrc_1.9.0.tgz
source root is surge
setting SOURCE_DATE_EPOCH to timestamp 1619004022 of file "surge/VERSION_GIT_INFO"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/zslfmqwn4ip8lc677mn2rp39j2zm6zck-glibc_build_fix.patch
patching file libs/catch2/include/catch2/catch2.hpp
substituteStream() in derivation surge-1.9.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'src/common/SurgeStorage.cpp')
patching script interpreter paths in scripts/linux/
scripts/linux/package-vst3.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash"
scripts/linux/generate-lv2-ttl: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python"
scripts/linux/emit-vector-piggy: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/bin/python"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/ipmwvhjkkr1a89k8yzphjkwlkmb3i43p-surge-1.9.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/ipmwvhjkkr1a89k8yzphjkwlkmb3i43p-surge-1.9.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/ipmwvhjkkr1a89k8yzphjkwlkmb3i43p-surge-1.9.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/ipmwvhjkkr1a89k8yzphjkwlkmb3i43p-surge-1.9.0/share/doc/Surge -DCMAKE_INSTALL_INFODIR=/nix/store/ipmwvhjkkr1a89k8yzphjkwlkmb3i43p-surge-1.9.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/ipmwvhjkkr1a89k8yzphjkwlkmb3i43p-surge-1.9.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/ipmwvhjkkr1a89k8yzphjkwlkmb3i43p-surge-1.9.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/ipmwvhjkkr1a89k8yzphjkwlkmb3i43p-surge-1.9.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/ipmwvhjkkr1a89k8yzphjkwlkmb3i43p-surge-1.9.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/ipmwvhjkkr1a89k8yzphjkwlkmb3i43p-surge-1.9.0/lib -DCMAKE_STRIP=/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/ranlib -DCMAKE_AR=/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/ipmwvhjkkr1a89k8yzphjkwlkmb3i43p-surge-1.9.0
-- CMAKE_BUILD_TYPE is Release
-- The CXX compiler identification is GNU 15.2.0
-- The ASM compiler identification is GNU
-- Found assembler: /nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/gcc
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- CMake Version is 4.1.2
-- Compiler Version is 15.2.0
-- Building in 64 bit configuration
-- Found Git: /nix/store/qxd43y4pxz72vr4k7bq49z9kirc7aw63-git-minimal-2.54.0/bin/git (found version "2.54.0")
-- Adding download-extra-content target from https://github.com/surge-synthesizer/surge-extra-content.git
-- Performing Test SURGE_FILESYSTEM_STD_FS_FOUND
-- Performing Test SURGE_FILESYSTEM_STD_FS_FOUND - Success
-- filesystem: Using std::filesystem from <filesystem>
-- The C compiler identification is GNU 15.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Escape is a possibility...
-- Looking for stdbool.h
-- Looking for stdbool.h - found
-- Looking for unistd.h
-- Looking for unistd.h - found
-- Checking processor clipping capabilities...
-- Performing Test CPU_CLIPS_POSITIVE
-- Performing Test CPU_CLIPS_POSITIVE - Failed
-- Performing Test CPU_CLIPS_NEGATIVE
-- Performing Test CPU_CLIPS_NEGATIVE - Failed
-- Checking processor clipping capabilities... none
-- Performing Test HAVE_VISIBILITY
-- Performing Test HAVE_VISIBILITY - Success
-- Found Git: /nix/store/qxd43y4pxz72vr4k7bq49z9kirc7aw63-git-minimal-2.54.0/bin/git (found version "2.54.0")
-- VERSION_GIT_INFO file is present; using that rather than git query
-- Setting up surge version
--   git hash is 91069f8 and branch is release/1.9.0
--   buildhost is localhost
--   buildarch is x86_64
-- Developer Local Build
-- Configuring a Release Build from 'release/1.9.0'
-- Using SURGE_VERSION=1.9.0.91069f8
-- Configuring /build/surge/build/geninclude/version.cpp
-- Found PkgConfig: /nix/store/1m05k7xgfnw6jc21xxk5681ni3ar97wf-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'cairo'
--   Found cairo, version 1.18.4
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
-- Checking for module 'fontconfig'
--   Found fontconfig, version 2.17.1
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
-- Checking for module 'x11'
--   Found x11, version 1.8.13
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
-- Checking for module 'xcb'
--   Found xcb, version 1.17.0
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
-- Checking for module 'xcb-cursor'
--   Found xcb-cursor, version 0.1.6
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
-- Checking for module 'xcb-keysyms'
--   Found xcb-keysyms, version 0.4.1
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
-- Checking for module 'xcb-util'
--   Found xcb-util, version 0.4.1
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
-- Checking for module 'xcb-xkb'
--   Found xcb-xkb, version 1.17.0
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
-- Checking for module 'xkbcommon'
--   Found xkbcommon, version 1.13.1
-- Checking for module 'xkbcommon-x11'
--   Found xkbcommon-x11, version 1.13.1
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
Package xdmcp was not found in the pkg-config search path.
Perhaps you should add the directory containing `xdmcp.pc'
to the PKG_CONFIG_PATH environment variable
Package 'xdmcp', required by 'xcb', not found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Python bindings disabled
-- Configuring done (4.3s)
-- Generating done (0.1s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

[0m
-- Build files have been written to: /build/surge/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16 SHELL=/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash
[  0%] [32mBuilding CXX object libs/tinyxml/CMakeFiles/tinyxml.dir/src/tinyxmlparser.cpp.o[0m
[  0%] [32mBuilding CXX object libs/tinyxml/CMakeFiles/tinyxml.dir/src/tinyxml.cpp.o[0m
[  0%] [32mBuilding CXX object libs/tinyxml/CMakeFiles/tinyxml.dir/src/tinyxmlerror.cpp.o[0m
[  0%] [32mBuilding CXX object libs/oddsound-mts/CMakeFiles/oddsound-mts.dir/MTS-ESP/Client/libMTSClient.cpp.o[0m
[  1%] [32mBuilding C object libs/libsamplerate/src/CMakeFiles/samplerate.dir/src_linear.c.o[0m
[  2%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/clouds/dsp/correlator.cc.o[0m
[  2%] [32mBuilding C object libs/libsamplerate/src/CMakeFiles/samplerate.dir/src_sinc.c.o[0m
[  2%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/clouds/dsp/granular_processor.cc.o[0m
[  2%] [32mBuilding C object libs/libsamplerate/src/CMakeFiles/samplerate.dir/samplerate.c.o[0m
[  2%] [32mBuilding C object libs/libsamplerate/src/CMakeFiles/samplerate.dir/src_zoh.c.o[0m
[  2%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/clouds/dsp/mu_law.cc.o[0m
[  2%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/clouds/dsp/pvoc/frame_transformation.cc.o[0m
[  2%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/clouds/dsp/pvoc/phase_vocoder.cc.o[0m
[  3%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/clouds/dsp/pvoc/stft.cc.o[0m
-- Found Git: /nix/store/qxd43y4pxz72vr4k7bq49z9kirc7aw63-git-minimal-2.54.0/bin/git (found version "2.54.0")
-- VERSION_GIT_INFO file is present; using that rather than git query
[  3%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/ADClip7.cpp.o[0m
-- Setting up surge version
--   git hash is 91069f8 and branch is release/1.9.0
--   buildhost is localhost
--   buildarch is x86_64
-- Developer Local Build
-- Configuring a Release Build from 'release/1.9.0'
-- Using SURGE_VERSION=1.9.0.91069f8
-- Configuring /build/surge/build/geninclude/version.cpp
[  3%] Built target git-info
[  3%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/clouds/resources.cc.o[0m
[  3%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/voice.cc.o[0m
[  3%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/ADClip7Proc.cpp.o[0m
[  3%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Air.cpp.o[0m
[  3%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/speech/lpc_speech_synth_phonemes.cc.o[0m
[  4%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/speech/lpc_speech_synth_controller.cc.o[0m
[  4%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/speech/lpc_speech_synth.cc.o[0m
[  4%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/AirProc.cpp.o[0m
[  5%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Apicolypse.cpp.o[0m
[  5%] [1m[32mLinking CXX static library liboddsound-mts.a[0m
[  5%] Built target oddsound-mts
[  5%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/speech/naive_speech_synth.cc.o[0m
[  5%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/ApicolypseProc.cpp.o[0m
[  5%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/speech/lpc_speech_synth_words.cc.o[0m
[  5%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/BassDrive.cpp.o[0m
[  5%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/BassDriveProc.cpp.o[0m
[  6%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/BitGlitter.cpp.o[0m
[  7%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/speech/sam_speech_synth.cc.o[0m
[  7%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/BitGlitterProc.cpp.o[0m
[  7%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/physical_modelling/string.cc.o[0m
[  7%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/BlockParty.cpp.o[0m
[  7%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/physical_modelling/resonator.cc.o[0m
[  7%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/BlockPartyProc.cpp.o[0m
[  7%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/physical_modelling/string_voice.cc.o[0m
[  8%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/BrightAmbience2.cpp.o[0m
[  9%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/physical_modelling/modal_voice.cc.o[0m
[  9%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/BrightAmbience2Proc.cpp.o[0m
[  9%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/engine/fm_engine.cc.o[0m
[  9%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/engine/swarm_engine.cc.o[0m
[  9%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/engine/wavetable_engine.cc.o[0m
[  9%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/BussColors4.cpp.o[0m
[ 10%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/engine/particle_engine.cc.o[0m
[ 10%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/engine/noise_engine.cc.o[0m
[ 10%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/engine/hi_hat_engine.cc.o[0m
[ 10%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/engine/chord_engine.cc.o[0m
[ 11%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/engine/waveshaping_engine.cc.o[0m
[ 12%] [1m[32mLinking CXX static library libtinyxml.a[0m
[ 12%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/engine/string_engine.cc.o[0m
[ 12%] Built target tinyxml
[ 12%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/BussColors4Proc.cpp.o[0m
[ 12%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/engine/modal_engine.cc.o[0m
[ 13%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/ButterComp2.cpp.o[0m
[ 13%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/engine/grain_engine.cc.o[0m
[ 13%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/ButterComp2Proc.cpp.o[0m
[ 14%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/engine/bass_drum_engine.cc.o[0m
[ 14%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Capacitor.cpp.o[0m
[ 14%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/engine/speech_engine.cc.o[0m
[ 14%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/engine/additive_engine.cc.o[0m
[ 14%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/engine/virtual_analog_engine.cc.o[0m
[ 14%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/CapacitorProc.cpp.o[0m
[ 15%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/dsp/engine/snare_drum_engine.cc.o[0m
[ 15%] [1m[32mLinking C static library libsamplerate.a[0m
[ 15%] Built target samplerate
[ 16%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Cojones.cpp.o[0m
[ 16%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/plaits/resources.cc.o[0m
[ 16%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/CojonesProc.cpp.o[0m
[ 16%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/stmlib/dsp/units.cc.o[0m
[ 16%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/stmlib/dsp/atan.cc.o[0m
[ 16%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Compresaturator.cpp.o[0m
[ 16%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/CompresaturatorProc.cpp.o[0m
[ 17%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/CrunchyGrooveWear.cpp.o[0m
[ 18%] [32mBuilding CXX object libs/eurorack/CMakeFiles/eurorack.dir/eurorack/stmlib/utils/random.cc.o[0m
[ 18%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/CrunchyGrooveWearProc.cpp.o[0m
[ 18%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/DeBessProc.cpp.o[0m
[ 18%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/DeBess.cpp.o[0m
[ 19%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/DeEss.cpp.o[0m
[ 19%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/DeEssProc.cpp.o[0m
[ 19%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/DeRez2.cpp.o[0m
[ 19%] [1m[32mLinking CXX static library libeurorack.a[0m
[ 19%] Built target eurorack
[ 19%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/DeRez2Proc.cpp.o[0m
[ 20%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/DeckWrecka.cpp.o[0m
[ 20%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/DeckWreckaProc.cpp.o[0m
[ 20%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Density.cpp.o[0m
[ 20%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/DensityProc.cpp.o[0m
[ 21%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Drive.cpp.o[0m
[ 21%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/DriveProc.cpp.o[0m
[ 21%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/DrumSlam.cpp.o[0m
[ 21%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/DrumSlamProc.cpp.o[0m
[ 21%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/DustBunny.cpp.o[0m
[ 22%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/DustBunnyProc.cpp.o[0m
[ 22%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Focus.cpp.o[0m
[ 22%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/FocusProc.cpp.o[0m
[ 22%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Fracture.cpp.o[0m
[ 23%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/FractureProc.cpp.o[0m
[ 23%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Galactic.cpp.o[0m
[ 23%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/GalacticProc.cpp.o[0m
[ 23%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/GrooveWear.cpp.o[0m
[ 24%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/GrooveWearProc.cpp.o[0m
[ 24%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/HardVacuum.cpp.o[0m
[ 24%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/HardVacuumProc.cpp.o[0m
[ 24%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Hombre.cpp.o[0m
[ 25%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/HombreProc.cpp.o[0m
[ 25%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Infinity.cpp.o[0m
[ 25%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/InfinityProc.cpp.o[0m
[ 25%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/IronOxide5.cpp.o[0m
[ 26%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/IronOxide5Proc.cpp.o[0m
[ 26%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Logical4.cpp.o[0m
[ 26%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Logical4Proc.cpp.o[0m
[ 26%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Loud.cpp.o[0m
[ 27%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/LoudProc.cpp.o[0m
[ 27%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/MatrixVerb.cpp.o[0m
[ 27%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/MatrixVerbProc.cpp.o[0m
[ 27%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Melt.cpp.o[0m
[ 28%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/MeltProc.cpp.o[0m
[ 28%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Mojo.cpp.o[0m
[ 28%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/MojoProc.cpp.o[0m
[ 28%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/NCSeventeen.cpp.o[0m
[ 29%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/NCSeventeenProc.cpp.o[0m
[ 29%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Noise.cpp.o[0m
[ 29%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/NoiseProc.cpp.o[0m
[ 29%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/OneCornerClip.cpp.o[0m
[ 30%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/OneCornerClipProc.cpp.o[0m
[ 30%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/PocketVerbs.cpp.o[0m
[ 30%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/PocketVerbsProc.cpp.o[0m
[ 30%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Point.cpp.o[0m
[ 30%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/PointProc.cpp.o[0m
[ 31%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Pop.cpp.o[0m
[ 31%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/PopProc.cpp.o[0m
[ 31%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Pressure4.cpp.o[0m
[ 31%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Pressure4Proc.cpp.o[0m
[ 32%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/PyeWacket.cpp.o[0m
[ 32%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/PyeWacketProc.cpp.o[0m
[ 32%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/SingleEndedTriode.cpp.o[0m
[ 33%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/SingleEndedTriodeProc.cpp.o[0m
[ 33%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Slew.cpp.o[0m
[ 33%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Slew2.cpp.o[0m
[ 33%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Slew2Proc.cpp.o[0m
[ 33%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/SlewProc.cpp.o[0m
[ 34%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Spiral2.cpp.o[0m
[ 34%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Spiral2Proc.cpp.o[0m
[ 34%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/StarChild.cpp.o[0m
[ 34%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/StarChildProc.cpp.o[0m
[ 35%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Surge.cpp.o[0m
[ 35%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/SurgeProc.cpp.o[0m
[ 35%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/ToTape6.cpp.o[0m
[ 35%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/ToTape6Proc.cpp.o[0m
[ 36%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/TripleSpread.cpp.o[0m
[ 36%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/TripleSpreadProc.cpp.o[0m
[ 36%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/UnBox.cpp.o[0m
[ 36%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/UnBoxProc.cpp.o[0m
[ 37%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Verbity.cpp.o[0m
[ 37%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/VerbityProc.cpp.o[0m
[ 37%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/VariMu.cpp.o[0m
[ 37%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/VariMuProc.cpp.o[0m
[ 38%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/VoiceOfTheStarship.cpp.o[0m
[ 38%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/VoiceOfTheStarshipProc.cpp.o[0m
[ 38%] [32mBuilding CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/AirWinBaseClass_pluginRegistry.cpp.o[0m
[ 38%] [1m[32mLinking CXX static library libairwindows.a[0m
[ 38%] Built target airwindows
[ 38%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/CombulatorEffect.cpp.o[0m
[ 38%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/BBDEnsembleEffect.cpp.o[0m
[ 38%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/ConditionerEffect.cpp.o[0m
[ 39%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/DistortionEffect.cpp.o[0m
[ 39%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/DualDelayEffect.cpp.o[0m
[ 39%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/Effect.cpp.o[0m
[ 39%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/Eq3BandEffect.cpp.o[0m
[ 40%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/FreqshiftEffect.cpp.o[0m
[ 40%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/NimbusEffect.cpp.o[0m
[ 40%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/GEQ11Effect.cpp.o[0m
[ 41%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/PhaserEffect.cpp.o[0m
[ 41%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/FlangerEffect.cpp.o[0m
[ 41%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/ResonatorEffect.cpp.o[0m
[ 41%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/Reverb1Effect.cpp.o[0m
[ 41%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/Reverb2Effect.cpp.o[0m
[ 42%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/RingModulatorEffect.cpp.o[0m
[ 42%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/RotarySpeakerEffect.cpp.o[0m
[ 42%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/TreemonsterEffect.cpp.o[0m
[ 42%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/VocoderEffect.cpp.o[0m
[ 42%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/airwindows/AirWindowsEffect.cpp.o[0m
[ 43%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/chowdsp/CHOWEffect.cpp.o[0m
[ 43%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/chowdsp/ExciterEffect.cpp.o[0m
[ 43%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/chowdsp/NeuronEffect.cpp.o[0m
[ 43%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/chowdsp/TapeEffect.cpp.o[0m
[ 44%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/chowdsp/bbd_utils/BBDDelayLine.cpp.o[0m
[ 44%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/chowdsp/exciter/LevelDetector.cpp.o[0m
[ 44%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/chowdsp/shared/DelayLine.cpp.o[0m
[ 44%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/chowdsp/tape/ChewProcessor.cpp.o[0m
[ 45%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/chowdsp/tape/DegradeProcessor.cpp.o[0m
[ 45%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/chowdsp/tape/HysteresisProcessing.cpp.o[0m
[ 45%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/chowdsp/tape/HysteresisProcessor.cpp.o[0m
[ 45%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/chowdsp/tape/LossFilter.cpp.o[0m
[ 46%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/effect/chowdsp/tape/ToneControl.cpp.o[0m
[ 46%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/filters/VintageLadders.cpp.o[0m
[ 46%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/filters/Obxd.cpp.o[0m
[ 46%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/filters/K35.cpp.o[0m
[ 47%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/filters/DiodeLadder.cpp.o[0m
[ 47%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/filters/NonlinearFeedback.cpp.o[0m
[ 47%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/filters/NonlinearStates.cpp.o[0m
[ 47%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/AliasOscillator.cpp.o[0m
[ 48%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/AudioInputOscillator.cpp.o[0m
[ 48%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/BiquadFilter.cpp.o[0m
[ 48%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/BiquadFilterSSE2.cpp.o[0m
[ 48%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/ClassicOscillator.cpp.o[0m
[ 49%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/DspUtilities.cpp.o[0m
[ 49%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/FilterCoefficientMaker.cpp.o[0m
[ 49%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/FM2Oscillator.cpp.o[0m
[ 49%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/FM3Oscillator.cpp.o[0m
[ 50%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/LanczosResampler.cpp.o[0m
[ 50%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/LfoModulationSource.cpp.o[0m
[ 50%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/ModernOscillator.cpp.o[0m
[ 50%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/MSEGModulationHelper.cpp.o[0m
[ 51%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/Oscillator.cpp.o[0m
[ 51%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/QuadFilterChain.cpp.o[0m
[ 51%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/QuadFilterUnit.cpp.o[0m
[ 51%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/SampleAndHoldOscillator.cpp.o[0m
[ 51%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/SineOscillator.cpp.o[0m
[ 52%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/StringOscillator.cpp.o[0m
[ 52%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/SurgeVoice.cpp.o[0m
[ 52%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/TwistOscillator.cpp.o[0m
[ 52%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/VectorizedSvfFilter.cpp.o[0m
[ 53%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/Wavetable.cpp.o[0m
[ 53%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/WavetableOscillator.cpp.o[0m
[ 53%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/dsp/WindowOscillator.cpp.o[0m
[ 53%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/util/FpuState.cpp.o[0m
[ 54%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/vt_dsp/basic_dsp.cpp.o[0m
[ 54%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/vt_dsp/halfratefilter.cpp.o[0m
[ 54%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/vt_dsp/lipol.cpp.o[0m
[ 54%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/vt_dsp/macspecific.cpp.o[0m
[ 55%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/DebugHelpers.cpp.o[0m
[ 55%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/Parameter.cpp.o[0m
[ 55%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/SurgePatch.cpp.o[0m
[ 55%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/SurgeStorage.cpp.o[0m
[ 56%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/UserDefaults.cpp.o[0m
[ 56%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/WavSupport.cpp.o[0m
[ 56%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/SkinModel.cpp.o[0m
[ 56%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/SkinModelImpl.cpp.o[0m
[ 57%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/src/common/SkinColors.cpp.o[0m
[ 57%] [32mBuilding CXX object CMakeFiles/surge-shared.dir/libs/strnatcmp/strnatcmp.cpp.o[0m
[ 57%] [1m[32mLinking CXX static library libsurge-shared.a[0m
[ 57%] Built target surge-shared
[ 57%] [1m[34mGenerating lintemp/ScalablePiggy.S[0m
[ 57%] [1m[34mGenerating lintemp/ScalablePiggy.S[0m
[ 58%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/src/common/SurgeSynthesizer.cpp.o[0m
[ 58%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/src/common/SurgeSynthesizerIDManagement.cpp.o[0m
[ 58%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/src/common/SurgeSynthesizerIO.cpp.o[0m
[ 58%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/geninclude/version.cpp.o[0m
[ 59%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/libs/midifile/src-library/MidiEvent.cpp.o[0m
[ 59%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/libs/midifile/src-library/Binasc.cpp.o[0m
[ 59%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/libs/midifile/src-library/MidiEventList.cpp.o[0m
[ 59%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/libs/midifile/src-library/MidiFile.cpp.o[0m
[ 59%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/src/headless/main.cpp.o[0m
[ 60%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/libs/midifile/src-library/MidiMessage.cpp.o[0m
[ 60%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/src/headless/UserInteractionsHeadless.cpp.o[0m
[ 60%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/src/headless/LinkFixesHeadless.cpp.o[0m
[ 61%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/src/headless/Player.cpp.o[0m
[ 61%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/src/headless/HeadlessUtils.cpp.o[0m
[ 61%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/src/headless/UnitTests.cpp.o[0m
[ 61%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/src/headless/UnitTestUtilities.cpp.o[0m
[ 62%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/SurgeSynthesizer.cpp.o[0m
[ 63%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/SurgeSynthesizer.cpp.o[0m
[ 63%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/SurgeSynthesizerIDManagement.cpp.o[0m
[ 63%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/SurgeSynthesizerIDManagement.cpp.o[0m
[ 63%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/SurgeSynthesizerIO.cpp.o[0m
[ 63%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/SurgeSynthesizerIO.cpp.o[0m
[ 63%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/geninclude/version.cpp.o[0m
[ 63%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/geninclude/version.cpp.o[0m
[ 64%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/src/headless/UnitTestsDSP.cpp.o[0m
[ 65%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/CAboutBox.cpp.o[0m
[ 65%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/CAboutBox.cpp.o[0m
[ 65%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/CDIBitmap.cpp.o[0m
[ 66%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/CDIBitmap.cpp.o[0m
[ 66%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/src/headless/UnitTestsFLT.cpp.o[0m
[ 66%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/CEffectSettings.cpp.o[0m
[ 66%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/CEffectSettings.cpp.o[0m
[ 66%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/CHSwitch2.cpp.o[0m
[ 66%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/CHSwitch2.cpp.o[0m
[ 67%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/CLFOGui.cpp.o[0m
[ 67%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/CMenuAsSlider.cpp.o[0m
[ 67%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/CLFOGui.cpp.o[0m
[ 67%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/CModulationSourceButton.cpp.o[0m
[ 67%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/src/headless/UnitTestsFX.cpp.o[0m
[ 67%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/CNumberField.cpp.o[0m
[ 68%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/CMenuAsSlider.cpp.o[0m
[ 68%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/src/headless/UnitTestsIO.cpp.o[0m
[ 68%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/CModulationSourceButton.cpp.o[0m
[ 68%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/COscillatorDisplay.cpp.o[0m
[ 69%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/src/headless/UnitTestsMIDI.cpp.o[0m
[ 70%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/CPatchBrowser.cpp.o[0m
[ 70%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/src/headless/UnitTestsMOD.cpp.o[0m
[ 70%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/CNumberField.cpp.o[0m
[ 70%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/COscillatorDisplay.cpp.o[0m
[ 70%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/src/headless/UnitTestsMSEG.cpp.o[0m
[ 70%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/CScalableBitmap.cpp.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/CPatchBrowser.cpp.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/src/headless/UnitTestsPARAM.cpp.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/CScalableBitmap.cpp.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/CSnapshotMenu.cpp.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/CSnapshotMenu.cpp.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/src/headless/UnitTestsTUN.cpp.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/CSurgeHyperlink.cpp.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/surge-headless.dir/src/headless/HeadlessNonTestFunctions.cpp.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/CSurgeHyperlink.cpp.o[0m
[ 73%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/CSurgeSlider.cpp.o[0m
[ 74%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/CSurgeSlider.cpp.o[0m
[ 74%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/CSurgeVuMeter.cpp.o[0m
[ 74%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/CSurgeVuMeter.cpp.o[0m
[ 74%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/CSwitchControl.cpp.o[0m
[ 74%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/CSwitchControl.cpp.o[0m
[ 74%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/CTextButtonWithHover.cpp.o[0m
[ 74%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/CTextButtonWithHover.cpp.o[0m
[ 75%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/CursorControlGuard.cpp.o[0m
[ 76%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/CursorControlGuard.cpp.o[0m
[ 76%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/CVerticalLabel.cpp.o[0m
[ 76%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/CVerticalLabel.cpp.o[0m
[ 76%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/guihelpers.cpp.o[0m
[ 76%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/ModulatorPresetManager.cpp.o[0m
[ 76%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/guihelpers.cpp.o[0m
[ 76%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/ModulatorPresetManager.cpp.o[0m
[ 77%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/MSEGEditor.cpp.o[0m
[ 77%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/RuntimeFont.cpp.o[0m
[ 78%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/MSEGEditor.cpp.o[0m
[ 78%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/SkinFontLoader.cpp.o[0m
[ 78%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/RuntimeFont.cpp.o[0m
[ 78%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/SkinSupport.cpp.o[0m
[ 79%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/SurgeBitmaps.cpp.o[0m
[ 79%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/SkinFontLoader.cpp.o[0m
[ 79%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/SkinSupport.cpp.o[0m
[ 80%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/SurgeBitmaps.cpp.o[0m
[ 80%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/SurgeGUIEditor.cpp.o[0m
[ 80%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/SurgeGUIEditor.cpp.o[0m
[ 80%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/SurgeGUIEditorHtmlGenerators.cpp.o[0m
[ 80%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/SurgeGUIEditorHtmlGenerators.cpp.o[0m
[ 80%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/common/gui/UIInstrumentation.cpp.o[0m
[ 80%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/common/gui/UIInstrumentation.cpp.o[0m
[ 81%] [32mBuilding ASM object CMakeFiles/surge-lv2-dll.dir/lintemp/ScalablePiggy.S.o[0m
[ 82%] [32mBuilding ASM object CMakeFiles/surge-vst3-dll.dir/lintemp/ScalablePiggy.S.o[0m
[ 82%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/vstgui.surge/vstgui/lib/platform/linux/cairobitmap.cpp.o[0m
[ 82%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vstgui.surge/vstgui/lib/platform/linux/cairobitmap.cpp.o[0m
[ 82%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/vstgui.surge/vstgui/lib/platform/linux/cairocontext.cpp.o[0m
[ 82%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/vstgui.surge/vstgui/lib/platform/linux/cairofont.cpp.o[0m
[ 82%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vstgui.surge/vstgui/lib/platform/linux/cairocontext.cpp.o[0m
[ 82%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vstgui.surge/vstgui/lib/platform/linux/cairofont.cpp.o[0m
[ 83%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/vstgui.surge/vstgui/lib/platform/linux/cairogradient.cpp.o[0m
[ 83%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/vstgui.surge/vstgui/lib/platform/linux/cairopath.cpp.o[0m
[ 83%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/vstgui.surge/vstgui/lib/platform/linux/linuxstring.cpp.o[0m
[ 84%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vstgui.surge/vstgui/lib/platform/linux/cairogradient.cpp.o[0m
[ 84%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vstgui.surge/vstgui/lib/platform/linux/cairopath.cpp.o[0m
[ 84%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vstgui.surge/vstgui/lib/platform/linux/linuxstring.cpp.o[0m
[ 84%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/vstgui.surge/vstgui/lib/platform/linux/x11fileselector.cpp.o[0m
[ 84%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/vstgui.surge/vstgui/lib/platform/linux/x11frame.cpp.o[0m
[ 84%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vstgui.surge/vstgui/lib/platform/linux/x11fileselector.cpp.o[0m
[ 85%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/vstgui.surge/vstgui/lib/platform/linux/x11platform.cpp.o[0m
[ 86%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vstgui.surge/vstgui/lib/platform/linux/x11frame.cpp.o[0m
[ 86%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/vstgui.surge/vstgui/lib/platform/linux/x11timer.cpp.o[0m
[ 86%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/vstgui.surge/vstgui/lib/platform/linux/x11utils.cpp.o[0m
[ 86%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vstgui.surge/vstgui/lib/platform/linux/x11platform.cpp.o[0m
[ 86%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vstgui.surge/vstgui/lib/platform/linux/x11timer.cpp.o[0m
[ 86%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/linux/DisplayInfoLinux.cpp.o[0m
[ 86%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vstgui.surge/vstgui/lib/platform/linux/x11utils.cpp.o[0m
[ 87%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/linux/DisplayInfoLinux.cpp.o[0m
[ 87%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/linux/RuntimeFontLinux.cpp.o[0m
[ 88%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/linux/RuntimeFontLinux.cpp.o[0m
[ 88%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/linux/UserInteractionsLinux.cpp.o[0m
[ 88%] [1m[32mLinking CXX executable surge-headless[0m
[ 88%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/linux/UserInteractionsLinux.cpp.o[0m
[ 88%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/vstgui.surge/vstgui/lib/platform/common/genericoptionmenu.cpp.o[0m
[ 88%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/vstgui.surge/vstgui/lib/platform/common/generictextedit.cpp.o[0m
[ 88%] Built target surge-headless
[ 88%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vstgui.surge/vstgui/lib/platform/common/genericoptionmenu.cpp.o[0m
[ 88%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vstgui.surge/vstgui/lib/platform/common/generictextedit.cpp.o[0m
[ 89%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vstgui.surge/vstgui/vstgui.cpp.o[0m
[ 90%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/vstgui.surge/vstgui/vstgui.cpp.o[0m
[ 90%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/vstgui.surge/vstgui/vstgui_uidescription.cpp.o[0m
[ 90%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vstgui.surge/vstgui/vstgui_uidescription.cpp.o[0m
[ 90%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/lv2/SurgeLv2Export.cpp.o[0m
[ 90%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/vst3/SurgeVst3Processor.cpp.o[0m
[ 90%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/vst3/surgeentry.cpp.o[0m
[ 90%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/lv2/SurgeLv2Ui.cpp.o[0m
[ 91%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/lv2/SurgeLv2Util.cpp.o[0m
[ 92%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/base/source/baseiids.cpp.o[0m
[ 92%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/lv2/SurgeLv2Vstgui.cpp.o[0m
[ 92%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/src/lv2/SurgeLv2Wrapper.cpp.o[0m
[ 92%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/base/source/fbuffer.cpp.o[0m
[ 92%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/base/source/fdebug.cpp.o[0m
[ 92%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/base/source/fdynlib.cpp.o[0m
[ 93%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/base/source/fobject.cpp.o[0m
[ 93%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/base/source/fstreamer.cpp.o[0m
[ 93%] [32mBuilding CXX object CMakeFiles/surge-lv2-dll.dir/vstgui.surge/vstgui/plugin-bindings/plugguieditor.cpp.o[0m
[ 93%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/base/source/fstring.cpp.o[0m
[ 93%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/base/source/updatehandler.cpp.o[0m
[ 94%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/base/thread/source/fcondition.cpp.o[0m
[ 94%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/base/thread/source/flock.cpp.o[0m
[ 94%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/pluginterfaces/base/conststringtable.cpp.o[0m
[ 94%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/pluginterfaces/base/coreiids.cpp.o[0m
[ 95%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/pluginterfaces/base/funknown.cpp.o[0m
[ 95%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/pluginterfaces/base/ustring.cpp.o[0m
[ 95%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/public.sdk/source/common/memorystream.cpp.o[0m
[ 95%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/public.sdk/source/common/pluginview.cpp.o[0m
[ 96%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/public.sdk/source/main/pluginfactoryvst3.cpp.o[0m
[ 96%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/public.sdk/source/vst/vstguieditor.cpp.o[0m
[ 96%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/public.sdk/source/vst/vstinitiids.cpp.o[0m
[ 96%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/public.sdk/source/vst/vstnoteexpressiontypes.cpp.o[0m
[ 97%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/public.sdk/source/vst/vstsinglecomponenteffect.cpp.o[0m
[ 97%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/public.sdk/source/vst/vstaudioeffect.cpp.o[0m
[ 97%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/public.sdk/source/vst/vstcomponent.cpp.o[0m
[ 97%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/public.sdk/source/vst/vstcomponentbase.cpp.o[0m
[ 98%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/public.sdk/source/vst/vstbus.cpp.o[0m
[ 98%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/public.sdk/source/vst/vstparameters.cpp.o[0m
[ 98%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/vst3sdk/public.sdk/source/main/linuxmain.cpp.o[0m
[ 98%] [32mBuilding CXX object CMakeFiles/surge-vst3-dll.dir/src/linux/LinuxVST3Helpers.cpp.o[0m
[ 99%] [1m[32mLinking CXX shared library libsurge-lv2-dll.so[0m
[100%] [1m[32mLinking CXX shared library libsurge-vst3-dll.so[0m
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: warning: CMakeFiles/surge-lv2-dll.dir/lintemp/ScalablePiggy.S.o: missing .note.GNU-stack section implies executable stack
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: NOTE: This behaviour is deprecated and will be removed in a future version of the linker
[100%] Built target surge-lv2-dll
Packaging up LV2 component
Traceback (most recent call last):
  File [35m"/build/surge/scripts/linux/generate-lv2-ttl"[0m, line [35m18[0m, in [35m<module>[0m
    dll = ctypes.cdll.LoadLibrary(dll_path)
  File [35m"/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/ctypes/__init__.py"[0m, line [35m482[0m, in [35mLoadLibrary[0m
    return [31mself._dlltype[0m[1;31m(name)[0m
           [31m~~~~~~~~~~~~~[0m[1;31m^^^^^^[0m
  File [35m"/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/ctypes/__init__.py"[0m, line [35m361[0m, in [35m__init__[0m
    self._handle = [31mself._load_library[0m[1;31m(name, mode, handle, winmode)[0m
                   [31m~~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
  File [35m"/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/ctypes/__init__.py"[0m, line [35m403[0m, in [35m_load_library[0m
    return _dlopen(name, mode)
[1;35mOSError[0m: [35m/build/surge/build/surge_products/Surge.lv2/Surge.so: cannot enable executable stack as shared object requires: Invalid argument[0m
make[2]: *** [CMakeFiles/Surge-LV2-Packaged.dir/build.make:78: Surge-LV2-Packaged] Error 1
make[1]: *** [CMakeFiles/Makefile2:554: CMakeFiles/Surge-LV2-Packaged.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: warning: CMakeFiles/surge-vst3-dll.dir/lintemp/ScalablePiggy.S.o: missing .note.GNU-stack section implies executable stack
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: NOTE: This behaviour is deprecated and will be removed in a future version of the linker
[100%] Built target surge-vst3-dll
make: *** [Makefile:111: all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.90, NixOS, 25.11 (Xantusia), 25.11.20260522.b77b3de`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"home-manager, nixos"`
 - channels(tristan): `""`
 - nixpkgs: `/nix/store/whpmnfw6wj42iy2r38i53kfiqd84mfw7-source`

### Notify maintainers

@magnetophon

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/533882
