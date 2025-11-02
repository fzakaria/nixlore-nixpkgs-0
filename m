From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] olive-editor: fix build
Date: Sun, 02 Nov 2025 18:53:19 +0000
Message-ID: <452190.r3408924535@nixpkgs.nixlore.dev>
In-Reply-To: <452190@nixpkgs.nixlore.dev>
References: <452190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452190#pullrequestreview-3408924535
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Still fails to build on my x86_64-linux, here are the full logs:

1qm0pxphfp70ss1c8l8xq11fjm347ip-olive-editor-unstable-2023-06-12.drv.log
```
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/zpig3vzwq92ghmzs1lg462rcswz5vq86-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/n3p7g42w767bf9zvcdmw3m5v0agswm8s-olive-editor-openimageio-2.3-compat.patch
patching file app/render/renderer.cpp
substituteStream() in derivation olive-editor-unstable-2023-06-12: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file './app/node/project/serializer/serializer230220.cpp')
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/ngr6b8ik3vxam4zdj40y6y5fdjj7h6wf-olive-editor-unstable-2023-06-12/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/ngr6b8ik3vxam4zdj40y6y5fdjj7h6wf-olive-editor-unstable-2023-06-12/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/ngr6b8ik3vxam4zdj40y6y5fdjj7h6wf-olive-editor-unstable-2023-06-12/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/ngr6b8ik3vxam4zdj40y6y5fdjj7h6wf-olive-editor-unstable-2023-06-12/share/doc/olive-editor -DCMAKE_INSTALL_INFODIR=/nix/store/ngr6b8ik3vxam4zdj40y6y5fdjj7h6wf-olive-editor-unstable-2023-06-12/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/ngr6b8ik3vxam4zdj40y6y5fdjj7h6wf-olive-editor-unstable-2023-06-12/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/ngr6b8ik3vxam4zdj40y6y5fdjj7h6wf-olive-editor-unstable-2023-06-12/include -DCMAKE_INSTALL_SBINDIR=/nix/store/ngr6b8ik3vxam4zdj40y6y5fdjj7h6wf-olive-editor-unstable-2023-06-12/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/ngr6b8ik3vxam4zdj40y6y5fdjj7h6wf-olive-editor-unstable-2023-06-12/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/ngr6b8ik3vxam4zdj40y6y5fdjj7h6wf-olive-editor-unstable-2023-06-12/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/ngr6b8ik3vxam4zdj40y6y5fdjj7h6wf-olive-editor-unstable-2023-06-12 -DBUILD_QT6=1 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/qld4r900hwnf2qq2pl6v1811zgpj4i51-qttools-6.10.0 -DQT_OPTIONAL_TOOLS_PATH=/nix/store/qld4r900hwnf2qq2pl6v1811zgpj4i51-qttools-6.10.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found OpenGL: /nix/store/as2rg79vk4z7frb7hy27nmadc3fp1a4j-libglvnd-1.7.0/lib/libOpenGL.so
-- Found OpenColorIO: /nix/store/6v2alwkjl099bfpii8hhgdcxnxpv2vrv-opencolorio-2.4.2/lib/libOpenColorIO.so (found suitable version "2.4.2", minimum required is "2.1.1")
-- Found OpenImageIO: /nix/store/4qkfzzc9yzhvbckj1cz84nn0bhkh7js7-openimageio-2.4.15.0/lib/libOpenImageIO.so;/nix/store/4qkfzzc9yzhvbckj1cz84nn0bhkh7js7-openimageio-2.4.15.0/lib/libOpenImageIO_Util.so (found suitable version "2.4.15", minimum required is "2.1.12")
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found CONFIG for OpenEXR 3 (OPENEXR_VERSION=3.3.5)
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/icyb0ffm7i4sajzphnf818firkqlx71h-vulkan-headers-1.4.328.0/include
-- Found FFMPEG: /nix/store/yjanmflpijsapfrv9l371kayrdzx6gw2-ffmpeg-6.1.2-dev/include (found suitable version "6.1.2", minimum required is "3.0") found components: avutil avcodec avformat avfilter swscale swresample
-- Found PortAudio: /nix/store/mz9n0p4x390ypqwm3055783m5c8lp061-portaudio-190700_20210406/lib/libportaudio.so
-- Looking for C++ include pa_jack.h
-- Looking for C++ include pa_jack.h - found
-- Could NOT find OpenTimelineIO (missing: OTIO_LIBRARIES OTIO_INCLUDE_DIRS OTIO_DEPS_INCLUDE_DIR) 
   OpenTimelineIO interchange will be disabled.
-- Could NOT find GoogleCrashpad (missing: CRASHPAD_CLIENT_LIB CRASHPAD_COMMON_LIB CRASHPAD_UTIL_LIB CRASHPAD_BASE_LIB BREAKPAD_BIN_DIR CRASHPAD_BUILD_INCLUDE_DIR CRASHPAD_CLIENT_INCLUDE_DIR CRASHPAD_BASE_INCLUDE_DIR CRASHPAD_COMPAT_LIB) 
   Automatic crash reporting will be disabled.
-- Found FFMPEG: /nix/store/yjanmflpijsapfrv9l371kayrdzx6gw2-ffmpeg-6.1.2-dev/include (found suitable version "6.1.2", minimum required is "3.0") found components: avutil
-- Could NOT find OpenTimelineIO (missing: OTIO_LIBRARIES OTIO_INCLUDE_DIRS OTIO_DEPS_INCLUDE_DIR) 
   OpenTimelineIO interchange will be disabled.
-- The following OPTIONAL packages have been found:

 * Qt6Core
 * Vulkan
 * Qt6DBusTools (required version >= 6.10.0)
 * Qt6Gui
 * Qt6CoreTools (required version >= 6.10.0)
 * Qt6GuiTools (required version >= 6.10.0)
 * Qt6WidgetsTools (required version >= 6.10.0)
 * Qt6Widgets
 * WrapVulkanHeaders
 * Qt6OpenGL
 * Qt6LinguistTools
 * Qt6Concurrent
 * Qt6Network
 * Qt6OpenGLWidgets
 * Qt6Test (required version >= 6.2.0)

-- The following REQUIRED packages have been found:

 * OpenColorIO (required version >= 2.1.1)
 * OpenImageIO (required version >= 2.1.12)
 * OpenEXR
 * Threads
 * QT
 * PortAudio
 * FFMPEG (required version >= 3.0)
 * Imath
 * OpenGL
 * Qt6 (required version >= 6.2.0)

-- The following OPTIONAL packages have not been found:

 * GoogleCrashpad
 * OpenTimelineIO

-- Configuring done (2.4s)
CMake Error at ext/KDDockWidgets/src/CMakeLists.txt:306 (target_link_libraries):
  Target "kddockwidgets" links to:

    Qt6::WidgetsPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.



-- Generating done (0.3s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_C_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


CMake Generate step failed.  Build files cannot be regenerated correctly.
```
