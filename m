From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangohud: migrate to by-name
Date: Thu, 05 Mar 2026 20:55:54 +0000
Message-ID: <496987.patch.3304a302e007@nixpkgs.nixlore.dev>
In-Reply-To: <496987@nixpkgs.nixlore.dev>
References: <496987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496987/commits/3304a302e007002ba6775e3f75aa4634ab9e44ac
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/mangohud/hardcode-dependencies.patch   |  73 +++++
 pkgs/by-name/ma/mangohud/package.nix          | 256 ++++++++++++++++++
 .../ma/mangohud/preload-nix-workaround.patch  |  31 +++
 pkgs/tools/graphics/mangohud/default.nix      | 253 -----------------
 .../mangohud/hardcode-dependencies.patch      |  73 -----
 .../mangohud/preload-nix-workaround.patch     |  31 ---
 pkgs/top-level/all-packages.nix               |   5 -
 7 files changed, 360 insertions(+), 362 deletions(-)
 create mode 100644 pkgs/by-name/ma/mangohud/hardcode-dependencies.patch
 create mode 100644 pkgs/by-name/ma/mangohud/package.nix
 create mode 100644 pkgs/by-name/ma/mangohud/preload-nix-workaround.patch
 delete mode 100644 pkgs/tools/graphics/mangohud/default.nix
 delete mode 100644 pkgs/tools/graphics/mangohud/hardcode-dependencies.patch
 delete mode 100644 pkgs/tools/graphics/mangohud/preload-nix-workaround.patch

diff --git a/pkgs/by-name/ma/mangohud/hardcode-dependencies.patch b/pkgs/by-name/ma/mangohud/hardcode-dependencies.patch
new file mode 100644
index 000000000000..14589826208d
--- /dev/null
+++ b/pkgs/by-name/ma/mangohud/hardcode-dependencies.patch
@@ -0,0 +1,73 @@
+diff --git a/src/dbus.cpp b/src/dbus.cpp
+index 7379af1..4eef3fe 100644
+--- a/src/dbus.cpp
++++ b/src/dbus.cpp
+@@ -152,7 +152,7 @@ bool dbus_manager::get_media_player_metadata(metadata& meta, std::string name) {
+ }
+ 
+ bool dbus_manager::init_internal() {
+-    if (!m_dbus_ldr.IsLoaded() && !m_dbus_ldr.Load("libdbus-1.so.3")) {
++    if (!m_dbus_ldr.IsLoaded() && !m_dbus_ldr.Load("@libdbus@/lib/libdbus-1.so.3")) {
+         SPDLOG_ERROR("Could not load libdbus-1.so.3");
+         return false;
+     }
+diff --git a/src/loaders/loader_glx.cpp b/src/loaders/loader_glx.cpp
+index aa453b8..0f6479d 100644
+--- a/src/loaders/loader_glx.cpp
++++ b/src/loaders/loader_glx.cpp
+@@ -23,7 +23,7 @@ bool glx_loader::Load() {
+   handle = real_dlopen("glxtrace.so", RTLD_LAZY);
+ #endif
+   if (!handle)
+-    handle = real_dlopen("libGL.so.1", RTLD_LAZY);
++    handle = real_dlopen("@libGL@/lib/libGL.so.1", RTLD_LAZY);
+   if (!handle) {
+     SPDLOG_ERROR("Failed to open " MANGOHUD_ARCH " libGL.so.1: {}", dlerror());
+     return false;
+diff --git a/src/loaders/loader_x11.cpp b/src/loaders/loader_x11.cpp
+index 214fd50..2f08857 100644
+--- a/src/loaders/loader_x11.cpp
++++ b/src/loaders/loader_x11.cpp
+@@ -110,6 +110,6 @@ static std::shared_ptr<libx11_loader> loader;
+ std::shared_ptr<libx11_loader> get_libx11()
+ {
+     if (!loader)
+-        loader = std::make_shared<libx11_loader>("libX11.so.6");
++        loader = std::make_shared<libx11_loader>("@libX11@/lib/libX11.so.6");
+     return loader;
+ }
+diff --git a/src/logging.cpp b/src/logging.cpp
+index 4ef7023..e24f6da 100644
+--- a/src/logging.cpp
++++ b/src/logging.cpp
+@@ -28,8 +28,12 @@ string exec(string command) {
+ #endif
+     std::array<char, 128> buffer;
+     std::string result;
++
++    char* originalPath = getenv("PATH");
++    setenv("PATH", "@path@", 1);
+     auto deleter = [](FILE* ptr){ pclose(ptr); };
+     std::unique_ptr<FILE, decltype(deleter)> pipe(popen(command.c_str(), "r"), deleter);
++    setenv("PATH", originalPath, 1);
+     if (!pipe) {
+       return "popen failed!";
+     }
+diff --git a/src/pci_ids.cpp b/src/pci_ids.cpp
+index 002a843..5a6262b 100644
+--- a/src/pci_ids.cpp
++++ b/src/pci_ids.cpp
+@@ -24,11 +24,9 @@ static std::istream& get_uncommented_line(std::istream& is, std::string &line)
+ void parse_pciids()
+ {
+     std::ifstream file;
+-    file.open("/usr/share/hwdata/pci.ids");
++    file.open("@hwdata@/share/hwdata/pci.ids");
+     if (file.fail()){
+-        file.open("/usr/share/misc/pci.ids");
+-        if (file.fail())
+-            SPDLOG_ERROR("can't find file pci.ids");
++        SPDLOG_ERROR("can't find file pci.ids");
+     }
+ 
+     std::string line;
diff --git a/pkgs/by-name/ma/mangohud/package.nix b/pkgs/by-name/ma/mangohud/package.nix
new file mode 100644
index 000000000000..36d24d92a496
--- /dev/null
+++ b/pkgs/by-name/ma/mangohud/package.nix
@@ -0,0 +1,256 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  replaceVars,
+  coreutils,
+  curl,
+  gnugrep,
+  gnused,
+  xdg-utils,
+  dbus,
+  libGL,
+  libx11,
+  hwdata,
+  pkgsi686Linux,
+  addDriverRunpath,
+  appstream,
+  glslang,
+  python3Packages,
+  meson,
+  ninja,
+  pkg-config,
+  unzip,
+  wayland,
+  linuxPackages,
+  spdlog,
+  libxkbcommon,
+  glfw,
+  libxrandr,
+  x11Support ? true,
+  waylandSupport ? true,
+  nvidiaSupport ? lib.meta.availableOn stdenv.hostPlatform linuxPackages.nvidia_x11.settings.libXNVCtrl,
+  gamescopeSupport ? true,
+  mangoappSupport ? gamescopeSupport,
+  mangohudctlSupport ? gamescopeSupport,
+  lowerBitnessSupport ? stdenv.hostPlatform.isx86_64, # Support 32 bit on 64bit
+  nix-update-script,
+}:
+
+assert lib.assertMsg (
+  x11Support || waylandSupport
+) "either x11Support or waylandSupport should be enabled";
+
+assert lib.assertMsg (nvidiaSupport -> x11Support) "nvidiaSupport requires x11Support";
+assert lib.assertMsg (mangoappSupport -> x11Support) "mangoappSupport requires x11Support";
+
+let
+  # Derived from subprojects/imgui.wrap
+  imgui = rec {
+    version = "1.89.9";
+    src = fetchFromGitHub {
+      owner = "ocornut";
+      repo = "imgui";
+      tag = "v${version}";
+      hash = "sha256-0k9jKrJUrG9piHNFQaBBY3zgNIKM23ZA879NY+MNYTU=";
+    };
+    patch = fetchurl {
+      url = "https://wrapdb.mesonbuild.com/v2/imgui_${version}-1/get_patch";
+      hash = "sha256-myEpDFl9dr+NTus/n/oCSxHZ6mxh6R1kjMyQtChD1YQ=";
+    };
+  };
+
+  # Derived from subprojects/implot.wrap
+  implot = rec {
+    version = "0.16";
+    src = fetchFromGitHub {
+      owner = "epezent";
+      repo = "implot";
+      tag = "v${version}";
+      hash = "sha256-/wkVsgz3wiUVZBCgRl2iDD6GWb+AoHN+u0aeqHHgem0=";
+    };
+    patch = fetchurl {
+      url = "https://wrapdb.mesonbuild.com/v2/implot_${version}-1/get_patch";
+      hash = "sha256-HGsUYgZqVFL6UMHaHdR/7YQfKCMpcsgtd48pYpNlaMc=";
+    };
+  };
+
+  # Derived from subprojects/vulkan-headers.wrap
+  vulkan-headers = rec {
+    version = "1.2.158";
+    src = fetchFromGitHub {
+      owner = "KhronosGroup";
+      repo = "Vulkan-Headers";
+      tag = "v${version}";
+      hash = "sha256-5uyk2nMwV1MjXoa3hK/WUeGLwpINJJEvY16kc5DEaks=";
+    };
+    patch = fetchurl {
+      url = "https://wrapdb.mesonbuild.com/v2/vulkan-headers_${version}-2/get_patch";
+      hash = "sha256-hgNYz15z9FjNHoj4w4EW0SOrQh1c4uQSnsOOrt2CDhc=";
+    };
+  };
+  libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
+  mangohud32 = pkgsi686Linux.mangohud;
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mangohud";
+  version = "0.8.2";
+
+  src = fetchFromGitHub {
+    owner = "flightlessmango";
+    repo = "MangoHud";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-BZ3R7D2zOlg69rx4y2FzzjpXuPOv913TOz9kSvRN+Wg=";
+  };
+
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+
+  # Unpack subproject sources
+  postUnpack = ''
+    (
+      cd "$sourceRoot/subprojects"
+      cp -R --no-preserve=mode,ownership ${imgui.src} imgui-${imgui.version}
+      cp -R --no-preserve=mode,ownership ${implot.src} implot-${implot.version}
+      cp -R --no-preserve=mode,ownership ${vulkan-headers.src} Vulkan-Headers-${vulkan-headers.version}
+    )
+  '';
+
+  patches = [
+    # Add @libraryPath@ template variable to fix loading the preload
+    # library and @dataPath@ to support overlaying Vulkan apps without
+    # requiring MangoHud to be installed
+    ./preload-nix-workaround.patch
+
+    # Hard code dependencies. Can't use makeWrapper since the Vulkan
+    # layer can be used without the mangohud executable by setting MANGOHUD=1.
+    (replaceVars ./hardcode-dependencies.patch {
+      path = lib.makeBinPath [
+        coreutils
+        curl
+        gnugrep
+        gnused
+        xdg-utils
+      ];
+
+      libdbus = dbus.lib;
+      libGL = libGL;
+      libX11 = libx11;
+      inherit hwdata;
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace bin/mangohud.in \
+      --subst-var-by libraryPath ${
+        lib.makeSearchPath "lib/mangohud" (
+          [
+            (placeholder "out")
+          ]
+          ++ lib.optional lowerBitnessSupport mangohud32
+        )
+      } \
+      --subst-var-by version "${finalAttrs.version}" \
+      --subst-var-by dataDir ${placeholder "out"}/share
+
+    (
+      cd subprojects
+      unzip ${imgui.patch}
+      unzip ${implot.patch}
+      unzip ${vulkan-headers.patch}
+    )
+  '';
+
+  mesonFlags = [
+    "-Duse_system_spdlog=enabled"
+    "-Dtests=disabled" # amdgpu test segfaults in nix sandbox
+    (lib.mesonEnable "with_x11" x11Support)
+    (lib.mesonEnable "with_wayland" waylandSupport)
+    (lib.mesonEnable "with_xnvctrl" nvidiaSupport)
+    (lib.mesonBool "mangoapp" mangoappSupport)
+    (lib.mesonBool "mangohudctl" mangohudctlSupport)
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    addDriverRunpath
+    glslang
+    python3Packages.mako
+    meson
+    ninja
+    pkg-config
+    unzip
+  ];
+
+  buildInputs = [
+    dbus
+    spdlog
+  ]
+  ++ lib.optional waylandSupport wayland
+  ++ lib.optional x11Support libx11
+  ++ lib.optional nvidiaSupport libXNVCtrl
+  ++ lib.optional (x11Support || waylandSupport) libxkbcommon
+  ++ lib.optionals mangoappSupport [
+    glfw
+    libxrandr
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    appstream
+  ];
+
+  # Support 32bit Vulkan applications by linking in 32bit Vulkan layers
+  # This is needed for the same reason the 32bit preload workaround is needed.
+  postInstall = lib.optionalString lowerBitnessSupport ''
+    ln -s ${mangohud32}/share/vulkan/implicit_layer.d/MangoHud.x86.json \
+      "$out/share/vulkan/implicit_layer.d"
+  '';
+
+  postFixup =
+    let
+      archMap = {
+        "x86_64-linux" = "x86_64";
+        "i686-linux" = "x86";
+      };
+      layerPlatform = archMap."${stdenv.hostPlatform.system}" or null;
+    in
+    # We need to give the different layers separate names or else the loader
+    # might try the 32-bit one first, fail and not attempt to load the 64-bit
+    # layer under the same name.
+    lib.optionalString (layerPlatform != null) ''
+      substituteInPlace $out/share/vulkan/implicit_layer.d/MangoHud.${layerPlatform}.json \
+        --replace-fail "VK_LAYER_MANGOHUD_overlay" "VK_LAYER_MANGOHUD_overlay_${toString stdenv.hostPlatform.parsed.cpu.bits}"
+    ''
+    + lib.optionalString nvidiaSupport ''
+      # Add OpenGL driver and libXNVCtrl paths to RUNPATH to support NVIDIA cards
+      addDriverRunpath "$out/lib/mangohud/libMangoHud.so"
+      patchelf --add-rpath ${libXNVCtrl}/lib "$out/lib/mangohud/libMangoHud.so"
+    ''
+    + lib.optionalString mangoappSupport ''
+      addDriverRunpath "$out/bin/mangoapp"
+    '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Vulkan and OpenGL overlay for monitoring FPS, temperatures, CPU/GPU load and more";
+    homepage = "https://github.com/flightlessmango/MangoHud";
+    changelog = "https://github.com/flightlessmango/MangoHud/releases/tag/v${finalAttrs.version}";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      kira-bruneau
+      zeratax
+    ];
+    mainProgram = "mangohud";
+  };
+})
diff --git a/pkgs/by-name/ma/mangohud/preload-nix-workaround.patch b/pkgs/by-name/ma/mangohud/preload-nix-workaround.patch
new file mode 100644
index 000000000000..fe3761cdf54e
--- /dev/null
+++ b/pkgs/by-name/ma/mangohud/preload-nix-workaround.patch
@@ -0,0 +1,31 @@
+diff --git a/bin/mangohud.in b/bin/mangohud.in
+index 4cffeed..c19b635 100755
+--- a/bin/mangohud.in
++++ b/bin/mangohud.in
+@@ -13,7 +13,9 @@ fi
+ DISABLE_LD_PRELOAD="cs2.sh
+ "
+ 
+-MANGOHUD_LIB_NAME="@ld_libdir_mangohud@libMangoHud_shim.so"
++LD_LIBRARY_PATH="@libraryPath@${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
++XDG_DATA_DIRS="@dataDir@${XDG_DATA_DIRS:+:$XDG_DATA_DIRS}"
++MANGOHUD_LIB_NAME="libMangoHud_shim.so"
+ 
+ if [ "$1" = "--version" ]; then
+     echo @version@
+@@ -39,7 +41,7 @@ for exe in $DISABLE_LD_PRELOAD; do
+ done
+ 
+ if [ "$disable_preload" = true ]; then
+-    exec env MANGOHUD=1 "$@"
++    exec env MANGOHUD=1 LD_LIBRARY_PATH="${LD_LIBRARY_PATH}" XDG_DATA_DIRS="${XDG_DATA_DIRS}" "$@"
+ else
+     # Make sure we don't append mangohud lib multiple times
+     # otherwise, this could cause issues with the steam runtime
+@@ -52,5 +54,5 @@ else
+             LD_PRELOAD="${LD_PRELOAD:+$LD_PRELOAD:}${MANGOHUD_LIB_NAME}"
+     esac
+ 
+-    exec env MANGOHUD=1 LD_PRELOAD="${LD_PRELOAD}" "$@"
++    exec env MANGOHUD=1 LD_PRELOAD="${LD_PRELOAD}" LD_LIBRARY_PATH="${LD_LIBRARY_PATH}" XDG_DATA_DIRS="${XDG_DATA_DIRS}" "$@"
+ fi
diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
deleted file mode 100644
index aab550797ac2..000000000000
--- a/pkgs/tools/graphics/mangohud/default.nix
+++ /dev/null
@@ -1,253 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchurl,
-  replaceVars,
-  coreutils,
-  curl,
-  gnugrep,
-  gnused,
-  xdg-utils,
-  dbus,
-  libGL,
-  libx11,
-  hwdata,
-  mangohud32,
-  addDriverRunpath,
-  appstream,
-  glslang,
-  python3Packages,
-  meson,
-  ninja,
-  pkg-config,
-  unzip,
-  wayland,
-  libXNVCtrl,
-  spdlog,
-  libxkbcommon,
-  glfw,
-  libxrandr,
-  x11Support ? true,
-  waylandSupport ? true,
-  nvidiaSupport ? lib.meta.availableOn stdenv.hostPlatform libXNVCtrl,
-  gamescopeSupport ? true,
-  mangoappSupport ? gamescopeSupport,
-  mangohudctlSupport ? gamescopeSupport,
-  lowerBitnessSupport ? stdenv.hostPlatform.isx86_64, # Support 32 bit on 64bit
-  nix-update-script,
-}:
-
-assert lib.assertMsg (
-  x11Support || waylandSupport
-) "either x11Support or waylandSupport should be enabled";
-
-assert lib.assertMsg (nvidiaSupport -> x11Support) "nvidiaSupport requires x11Support";
-assert lib.assertMsg (mangoappSupport -> x11Support) "mangoappSupport requires x11Support";
-
-let
-  # Derived from subprojects/imgui.wrap
-  imgui = rec {
-    version = "1.89.9";
-    src = fetchFromGitHub {
-      owner = "ocornut";
-      repo = "imgui";
-      tag = "v${version}";
-      hash = "sha256-0k9jKrJUrG9piHNFQaBBY3zgNIKM23ZA879NY+MNYTU=";
-    };
-    patch = fetchurl {
-      url = "https://wrapdb.mesonbuild.com/v2/imgui_${version}-1/get_patch";
-      hash = "sha256-myEpDFl9dr+NTus/n/oCSxHZ6mxh6R1kjMyQtChD1YQ=";
-    };
-  };
-
-  # Derived from subprojects/implot.wrap
-  implot = rec {
-    version = "0.16";
-    src = fetchFromGitHub {
-      owner = "epezent";
-      repo = "implot";
-      tag = "v${version}";
-      hash = "sha256-/wkVsgz3wiUVZBCgRl2iDD6GWb+AoHN+u0aeqHHgem0=";
-    };
-    patch = fetchurl {
-      url = "https://wrapdb.mesonbuild.com/v2/implot_${version}-1/get_patch";
-      hash = "sha256-HGsUYgZqVFL6UMHaHdR/7YQfKCMpcsgtd48pYpNlaMc=";
-    };
-  };
-
-  # Derived from subprojects/vulkan-headers.wrap
-  vulkan-headers = rec {
-    version = "1.2.158";
-    src = fetchFromGitHub {
-      owner = "KhronosGroup";
-      repo = "Vulkan-Headers";
-      tag = "v${version}";
-      hash = "sha256-5uyk2nMwV1MjXoa3hK/WUeGLwpINJJEvY16kc5DEaks=";
-    };
-    patch = fetchurl {
-      url = "https://wrapdb.mesonbuild.com/v2/vulkan-headers_${version}-2/get_patch";
-      hash = "sha256-hgNYz15z9FjNHoj4w4EW0SOrQh1c4uQSnsOOrt2CDhc=";
-    };
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mangohud";
-  version = "0.8.2";
-
-  src = fetchFromGitHub {
-    owner = "flightlessmango";
-    repo = "MangoHud";
-    tag = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-BZ3R7D2zOlg69rx4y2FzzjpXuPOv913TOz9kSvRN+Wg=";
-  };
-
-  outputs = [
-    "out"
-    "doc"
-    "man"
-  ];
-
-  # Unpack subproject sources
-  postUnpack = ''
-    (
-      cd "$sourceRoot/subprojects"
-      cp -R --no-preserve=mode,ownership ${imgui.src} imgui-${imgui.version}
-      cp -R --no-preserve=mode,ownership ${implot.src} implot-${implot.version}
-      cp -R --no-preserve=mode,ownership ${vulkan-headers.src} Vulkan-Headers-${vulkan-headers.version}
-    )
-  '';
-
-  patches = [
-    # Add @libraryPath@ template variable to fix loading the preload
-    # library and @dataPath@ to support overlaying Vulkan apps without
-    # requiring MangoHud to be installed
-    ./preload-nix-workaround.patch
-
-    # Hard code dependencies. Can't use makeWrapper since the Vulkan
-    # layer can be used without the mangohud executable by setting MANGOHUD=1.
-    (replaceVars ./hardcode-dependencies.patch {
-      path = lib.makeBinPath [
-        coreutils
-        curl
-        gnugrep
-        gnused
-        xdg-utils
-      ];
-
-      libdbus = dbus.lib;
-      libGL = libGL;
-      libX11 = libx11;
-      inherit hwdata;
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace bin/mangohud.in \
-      --subst-var-by libraryPath ${
-        lib.makeSearchPath "lib/mangohud" (
-          [
-            (placeholder "out")
-          ]
-          ++ lib.optional lowerBitnessSupport mangohud32
-        )
-      } \
-      --subst-var-by version "${finalAttrs.version}" \
-      --subst-var-by dataDir ${placeholder "out"}/share
-
-    (
-      cd subprojects
-      unzip ${imgui.patch}
-      unzip ${implot.patch}
-      unzip ${vulkan-headers.patch}
-    )
-  '';
-
-  mesonFlags = [
-    "-Duse_system_spdlog=enabled"
-    "-Dtests=disabled" # amdgpu test segfaults in nix sandbox
-    (lib.mesonEnable "with_x11" x11Support)
-    (lib.mesonEnable "with_wayland" waylandSupport)
-    (lib.mesonEnable "with_xnvctrl" nvidiaSupport)
-    (lib.mesonBool "mangoapp" mangoappSupport)
-    (lib.mesonBool "mangohudctl" mangohudctlSupport)
-  ];
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    addDriverRunpath
-    glslang
-    python3Packages.mako
-    meson
-    ninja
-    pkg-config
-    unzip
-  ];
-
-  buildInputs = [
-    dbus
-    spdlog
-  ]
-  ++ lib.optional waylandSupport wayland
-  ++ lib.optional x11Support libx11
-  ++ lib.optional nvidiaSupport libXNVCtrl
-  ++ lib.optional (x11Support || waylandSupport) libxkbcommon
-  ++ lib.optionals mangoappSupport [
-    glfw
-    libxrandr
-  ];
-
-  doCheck = true;
-
-  nativeCheckInputs = [
-    appstream
-  ];
-
-  # Support 32bit Vulkan applications by linking in 32bit Vulkan layers
-  # This is needed for the same reason the 32bit preload workaround is needed.
-  postInstall = lib.optionalString lowerBitnessSupport ''
-    ln -s ${mangohud32}/share/vulkan/implicit_layer.d/MangoHud.x86.json \
-      "$out/share/vulkan/implicit_layer.d"
-  '';
-
-  postFixup =
-    let
-      archMap = {
-        "x86_64-linux" = "x86_64";
-        "i686-linux" = "x86";
-      };
-      layerPlatform = archMap."${stdenv.hostPlatform.system}" or null;
-    in
-    # We need to give the different layers separate names or else the loader
-    # might try the 32-bit one first, fail and not attempt to load the 64-bit
-    # layer under the same name.
-    lib.optionalString (layerPlatform != null) ''
-      substituteInPlace $out/share/vulkan/implicit_layer.d/MangoHud.${layerPlatform}.json \
-        --replace-fail "VK_LAYER_MANGOHUD_overlay" "VK_LAYER_MANGOHUD_overlay_${toString stdenv.hostPlatform.parsed.cpu.bits}"
-    ''
-    + lib.optionalString nvidiaSupport ''
-      # Add OpenGL driver and libXNVCtrl paths to RUNPATH to support NVIDIA cards
-      addDriverRunpath "$out/lib/mangohud/libMangoHud.so"
-      patchelf --add-rpath ${libXNVCtrl}/lib "$out/lib/mangohud/libMangoHud.so"
-    ''
-    + lib.optionalString mangoappSupport ''
-      addDriverRunpath "$out/bin/mangoapp"
-    '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Vulkan and OpenGL overlay for monitoring FPS, temperatures, CPU/GPU load and more";
-    homepage = "https://github.com/flightlessmango/MangoHud";
-    changelog = "https://github.com/flightlessmango/MangoHud/releases/tag/v${finalAttrs.version}";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      kira-bruneau
-      zeratax
-    ];
-    mainProgram = "mangohud";
-  };
-})
diff --git a/pkgs/tools/graphics/mangohud/hardcode-dependencies.patch b/pkgs/tools/graphics/mangohud/hardcode-dependencies.patch
deleted file mode 100644
index 14589826208d..000000000000
--- a/pkgs/tools/graphics/mangohud/hardcode-dependencies.patch
+++ /dev/null
@@ -1,73 +0,0 @@
-diff --git a/src/dbus.cpp b/src/dbus.cpp
-index 7379af1..4eef3fe 100644
---- a/src/dbus.cpp
-+++ b/src/dbus.cpp
-@@ -152,7 +152,7 @@ bool dbus_manager::get_media_player_metadata(metadata& meta, std::string name) {
- }
- 
- bool dbus_manager::init_internal() {
--    if (!m_dbus_ldr.IsLoaded() && !m_dbus_ldr.Load("libdbus-1.so.3")) {
-+    if (!m_dbus_ldr.IsLoaded() && !m_dbus_ldr.Load("@libdbus@/lib/libdbus-1.so.3")) {
-         SPDLOG_ERROR("Could not load libdbus-1.so.3");
-         return false;
-     }
-diff --git a/src/loaders/loader_glx.cpp b/src/loaders/loader_glx.cpp
-index aa453b8..0f6479d 100644
---- a/src/loaders/loader_glx.cpp
-+++ b/src/loaders/loader_glx.cpp
-@@ -23,7 +23,7 @@ bool glx_loader::Load() {
-   handle = real_dlopen("glxtrace.so", RTLD_LAZY);
- #endif
-   if (!handle)
--    handle = real_dlopen("libGL.so.1", RTLD_LAZY);
-+    handle = real_dlopen("@libGL@/lib/libGL.so.1", RTLD_LAZY);
-   if (!handle) {
-     SPDLOG_ERROR("Failed to open " MANGOHUD_ARCH " libGL.so.1: {}", dlerror());
-     return false;
-diff --git a/src/loaders/loader_x11.cpp b/src/loaders/loader_x11.cpp
-index 214fd50..2f08857 100644
---- a/src/loaders/loader_x11.cpp
-+++ b/src/loaders/loader_x11.cpp
-@@ -110,6 +110,6 @@ static std::shared_ptr<libx11_loader> loader;
- std::shared_ptr<libx11_loader> get_libx11()
- {
-     if (!loader)
--        loader = std::make_shared<libx11_loader>("libX11.so.6");
-+        loader = std::make_shared<libx11_loader>("@libX11@/lib/libX11.so.6");
-     return loader;
- }
-diff --git a/src/logging.cpp b/src/logging.cpp
-index 4ef7023..e24f6da 100644
---- a/src/logging.cpp
-+++ b/src/logging.cpp
-@@ -28,8 +28,12 @@ string exec(string command) {
- #endif
-     std::array<char, 128> buffer;
-     std::string result;
-+
-+    char* originalPath = getenv("PATH");
-+    setenv("PATH", "@path@", 1);
-     auto deleter = [](FILE* ptr){ pclose(ptr); };
-     std::unique_ptr<FILE, decltype(deleter)> pipe(popen(command.c_str(), "r"), deleter);
-+    setenv("PATH", originalPath, 1);
-     if (!pipe) {
-       return "popen failed!";
-     }
-diff --git a/src/pci_ids.cpp b/src/pci_ids.cpp
-index 002a843..5a6262b 100644
---- a/src/pci_ids.cpp
-+++ b/src/pci_ids.cpp
-@@ -24,11 +24,9 @@ static std::istream& get_uncommented_line(std::istream& is, std::string &line)
- void parse_pciids()
- {
-     std::ifstream file;
--    file.open("/usr/share/hwdata/pci.ids");
-+    file.open("@hwdata@/share/hwdata/pci.ids");
-     if (file.fail()){
--        file.open("/usr/share/misc/pci.ids");
--        if (file.fail())
--            SPDLOG_ERROR("can't find file pci.ids");
-+        SPDLOG_ERROR("can't find file pci.ids");
-     }
- 
-     std::string line;
diff --git a/pkgs/tools/graphics/mangohud/preload-nix-workaround.patch b/pkgs/tools/graphics/mangohud/preload-nix-workaround.patch
deleted file mode 100644
index fe3761cdf54e..000000000000
--- a/pkgs/tools/graphics/mangohud/preload-nix-workaround.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-diff --git a/bin/mangohud.in b/bin/mangohud.in
-index 4cffeed..c19b635 100755
---- a/bin/mangohud.in
-+++ b/bin/mangohud.in
-@@ -13,7 +13,9 @@ fi
- DISABLE_LD_PRELOAD="cs2.sh
- "
- 
--MANGOHUD_LIB_NAME="@ld_libdir_mangohud@libMangoHud_shim.so"
-+LD_LIBRARY_PATH="@libraryPath@${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
-+XDG_DATA_DIRS="@dataDir@${XDG_DATA_DIRS:+:$XDG_DATA_DIRS}"
-+MANGOHUD_LIB_NAME="libMangoHud_shim.so"
- 
- if [ "$1" = "--version" ]; then
-     echo @version@
-@@ -39,7 +41,7 @@ for exe in $DISABLE_LD_PRELOAD; do
- done
- 
- if [ "$disable_preload" = true ]; then
--    exec env MANGOHUD=1 "$@"
-+    exec env MANGOHUD=1 LD_LIBRARY_PATH="${LD_LIBRARY_PATH}" XDG_DATA_DIRS="${XDG_DATA_DIRS}" "$@"
- else
-     # Make sure we don't append mangohud lib multiple times
-     # otherwise, this could cause issues with the steam runtime
-@@ -52,5 +54,5 @@ else
-             LD_PRELOAD="${LD_PRELOAD:+$LD_PRELOAD:}${MANGOHUD_LIB_NAME}"
-     esac
- 
--    exec env MANGOHUD=1 LD_PRELOAD="${LD_PRELOAD}" "$@"
-+    exec env MANGOHUD=1 LD_PRELOAD="${LD_PRELOAD}" LD_LIBRARY_PATH="${LD_LIBRARY_PATH}" XDG_DATA_DIRS="${XDG_DATA_DIRS}" "$@"
- fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a74ca9d7fd5c..9886ef78b806 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2939,11 +2939,6 @@ with pkgs;
 
   man = man-db;
 
-  mangohud = callPackage ../tools/graphics/mangohud {
-    libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
-    mangohud32 = pkgsi686Linux.mangohud;
-  };
-
   marimo = with python3Packages; toPythonApplication marimo;
 
   mcstatus = with python3Packages; toPythonApplication mcstatus;
