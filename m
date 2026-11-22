From: "Paul Harvey" <github@harvest316.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lastbook: init at 1.1.13
Date: Sun, 22 Nov 2026 02:54:27 +0000
Message-ID: <591568.patch.1a30ab52bded@nixpkgs.nixlore.dev>
In-Reply-To: <591568@nixpkgs.nixlore.dev>
References: <591568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591568/commits/1a30ab52bdedf6e6977e8bf02e19a54c47336721
X-GitHub-Login: harvest316
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/la/lastbook/lastbook-llm.nix | 126 ++++++++++++++++
 pkgs/by-name/la/lastbook/package.nix      | 175 ++++++++++++++++++++++
 2 files changed, 301 insertions(+)
 create mode 100644 pkgs/by-name/la/lastbook/lastbook-llm.nix
 create mode 100644 pkgs/by-name/la/lastbook/package.nix

diff --git a/pkgs/by-name/la/lastbook/lastbook-llm.nix b/pkgs/by-name/la/lastbook/lastbook-llm.nix
new file mode 100644
index 000000000000..9ad9a51187cd
--- /dev/null
+++ b/pkgs/by-name/la/lastbook/lastbook-llm.nix
@@ -0,0 +1,126 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  shaderc,
+  vulkan-headers,
+  vulkan-loader,
+  spirv-headers,
+  lastbookSrc,
+  version,
+  vulkanSupport ? true,
+}:
+
+# lastbook-llm: Lastbook's pipe-only local-AI runner (packaging/llm/lastbook_llm.cpp)
+# linked against llama.cpp at the exact build upstream evaluated and ships
+# (packaging/llm/build_llm_linux.sh). Speaks JSON lines on stdin/stdout, opens
+# no socket. ggml's backends are loaded at runtime from beside the binary: every
+# CPU variant of the architecture, plus Vulkan for GPUs.
+#
+# pkgs.llama-cpp cannot be reused: the runner compiles llama.cpp's internal
+# common/fit.cpp, log.cpp and json.cpp, which must match the libraries exactly,
+# and upstream pins the llama.cpp build its model evaluation ran on.
+let
+  llamaTag = "b12032";
+  llamaCpp = fetchFromGitHub {
+    owner = "ggml-org";
+    repo = "llama.cpp";
+    tag = llamaTag;
+    hash = "sha256-6VYDqRNeFWoD3/xep94OWLL+BOn1UYt+B2hDoK5jf6U=";
+  };
+in
+stdenv.mkDerivation {
+  pname = "lastbook-llm";
+  inherit version;
+
+  src = llamaCpp;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ]
+  ++ lib.optionals vulkanSupport [ shaderc ];
+  buildInputs = lib.optionals vulkanSupport [
+    vulkan-headers
+    vulkan-loader
+    spirv-headers
+  ];
+
+  # Upstream's configuration: shared libraries, backends as loadable modules,
+  # every CPU variant, OpenMP, Vulkan; no RPC backend, no curl/OpenSSL, none of
+  # llama.cpp's own programs (its CLI and server can download).
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+    (lib.cmakeBool "GGML_BACKEND_DL" true)
+    (lib.cmakeBool "GGML_CPU_ALL_VARIANTS" (
+      stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64
+    ))
+    (lib.cmakeBool "GGML_NATIVE" false)
+    (lib.cmakeBool "GGML_OPENMP" true)
+    (lib.cmakeBool "GGML_VULKAN" vulkanSupport)
+    (lib.cmakeBool "GGML_RPC" false)
+    (lib.cmakeBool "GGML_CCACHE" false)
+    (lib.cmakeBool "LLAMA_BUILD_COMMON" false)
+    (lib.cmakeBool "LLAMA_BUILD_TOOLS" false)
+    (lib.cmakeBool "LLAMA_BUILD_EXAMPLES" false)
+    (lib.cmakeBool "LLAMA_BUILD_TESTS" false)
+    (lib.cmakeBool "LLAMA_BUILD_SERVER" false)
+    (lib.cmakeBool "LLAMA_CURL" false)
+    (lib.cmakeBool "LLAMA_OPENSSL" false)
+    (lib.cmakeFeature "CMAKE_INSTALL_RPATH" "$ORIGIN")
+    (lib.cmakeBool "CMAKE_BUILD_WITH_INSTALL_RPATH" true)
+  ];
+
+  # Only the libraries (the default target also builds llama.cpp's own app).
+  buildPhase = ''
+    runHook preBuild
+
+    cmake --build . --target help > targets.txt
+    cpus=$(grep -oE '^ggml-cpu[a-z0-9_.-]*' targets.txt | sort -u | tr '\n' ' ' || true)
+    echo "CPU variants: $cpus"
+    cmake --build . -j $NIX_BUILD_CORES --target llama ${lib.optionalString vulkanSupport "ggml-vulkan"} $cpus
+
+    $CXX -std=c++17 -O3 -DNDEBUG \
+      -I../include -I../ggml/include -I../common -I../vendor -I../src \
+      ${lastbookSrc}/packaging/llm/lastbook_llm.cpp ../common/fit.cpp ../common/log.cpp ../common/json.cpp \
+      ${lastbookSrc}/packaging/llm/fit_unused_win.cpp \
+      -Lbin -lllama -lggml -lggml-base -pthread \
+      -Wl,-rpath,'$ORIGIN' -Wl,--enable-new-dtags -Wl,--as-needed -o lastbook-llm
+
+    runHook postBuild
+  '';
+
+  # The program and the libraries it loads, side by side (the backends are found
+  # next to the executable); one real file per SONAME, as upstream ships them.
+  installPhase = ''
+    runHook preInstall
+
+    d=$out/libexec/lastbook-llm
+    mkdir -p $d
+    install -m755 lastbook-llm $d/
+    for f in bin/libllama.so bin/libggml.so bin/libggml-base.so; do
+      cp -L $f $d/$(objdump -p $f | sed -n 's/^ *SONAME *//p')
+    done
+    cp bin/libggml-cpu*.so $d/
+    ${lib.optionalString vulkanSupport "cp bin/libggml-vulkan.so $d/"}
+    install -Dm644 ../LICENSE $out/share/licenses/lastbook-llm/LICENSE-llama.cpp.txt
+
+    runHook postInstall
+  '';
+
+  # libvulkan is dlopen'ed through the Vulkan backend's NEEDED entry; make sure
+  # the loader stays on the RUNPATH after shrinking.
+  postFixup = lib.optionalString vulkanSupport ''
+    patchelf --add-rpath ${lib.getLib vulkan-loader}/lib $out/libexec/lastbook-llm/libggml-vulkan.so
+  '';
+
+  meta = {
+    description = "Pipe-only JSON-lines local LLM runner for Lastbook, linked against llama.cpp ${llamaTag}";
+    homepage = "https://github.com/Immortal-Protocols/lastbook";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ harvest316 ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/la/lastbook/package.nix b/pkgs/by-name/la/lastbook/package.nix
new file mode 100644
index 000000000000..ac97ebd76bd5
--- /dev/null
+++ b/pkgs/by-name/la/lastbook/package.nix
@@ -0,0 +1,175 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  python3,
+  dpkg,
+  makeWrapper,
+  wrapGAppsHook3,
+  gobject-introspection,
+  gtk3,
+  webkitgtk_4_1,
+  libsoup_3,
+  glib-networking,
+  gst_all_1,
+  pkg-config,
+  callPackage,
+  withLocalAI ? true,
+}:
+
+let
+  pythonEnv = python3.withPackages (ps: [
+    ps.libzim
+    ps.numpy
+    ps.beautifulsoup4
+    ps.pypdfium2
+    ps.pygobject3
+  ]);
+
+  # Only for the build: upstream's icon step resizes a PNG with Pillow.
+  pythonBuild = python3.withPackages (ps: [ ps.pillow ]);
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lastbook";
+  version = "1.1.13";
+
+  src = fetchFromGitHub {
+    owner = "Immortal-Protocols";
+    repo = "lastbook";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cOBCGXanX9VidOtMTeJMzH+iEHH9iILjnMD6FS5soiQ=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    wrapGAppsHook3
+    gobject-introspection
+    pkg-config
+    pythonBuild
+  ];
+
+  buildInputs = [
+    gtk3
+    webkitgtk_4_1
+    libsoup_3
+    glib-networking
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good # MP4 demuxing, WebM
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-libav # H.264, AAC
+    # Many of the library's videos are AV1. gst-plugins-bad's libaom decoder is
+    # slow for them; use dav1d as upstream's .deb does, building only that
+    # plugin of gst-plugins-rs.
+    (gst_all_1.gst-plugins-rs.override { plugins = [ "dav1d" ]; })
+  ];
+
+  # In packaged mode the Linux shell drops every GI_TYPELIB*, GST_PLUGIN*,
+  # GIO_EXTRA_MODULES, LD_* ... variable before importing GTK, so nothing in the
+  # environment can swap in other code. The wrapper passes the store paths of
+  # typelibs and plugins through exactly three of those, so keep them.
+  postPatch = ''
+    substituteInPlace app/shell_linux.py \
+      --replace-fail \
+        "if k not in RENDERING_SWITCHES and k.startswith(" \
+        "if k not in RENDERING_SWITCHES and k not in ('GI_TYPELIB_PATH', 'GST_PLUGIN_SYSTEM_PATH_1_0', 'GIO_EXTRA_MODULES') and k.startswith("
+  '';
+
+  dontWrapGApps = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    # web/ and content/ as an app build ships them
+    python3 -I -B packaging/ship_app_files.py ship
+
+    # lastbooksrc: the GStreamer source element that plays lastbook:// video URLs
+    $CC -shared -fPIC -O2 -Wall packaging/linux/gst/lastbooksrc.c \
+      -o libgstlastbooksrc.so $(pkg-config --cflags --libs gstreamer-1.0 gstreamer-base-1.0)
+
+    runHook postBuild
+  '';
+
+  # The layout of upstream's /opt/lastbook (packaging/linux/build_app_linux.sh)
+  installPhase = ''
+    runHook preInstall
+
+    opt=$out/share/lastbook
+    mkdir -p $opt/app $opt/engine/setup $opt/setup $opt/gst
+    cp app/main.py app/bridge.py app/shell_linux.py $opt/app/
+    cp server.py retrieval.py assistant.py llm_local.py $opt/
+    cp engine/*.py $opt/engine/
+    cp engine/setup/*.py engine/setup/roots.pem $opt/engine/setup/
+    cp -R ship/web ship/content $opt/
+    cp ${finalAttrs.passthru.manifest} $opt/setup/manifest-v1.json
+    cp packaging/linux/lastbook.py $opt/
+    cp libgstlastbooksrc.so $opt/gst/
+    echo ${finalAttrs.version} > $opt/VERSION
+  ''
+  + lib.optionalString withLocalAI ''
+    ln -s ${finalAttrs.passthru.llm}/libexec/lastbook-llm $opt/llm
+  ''
+  + ''
+    install -Dm644 packaging/linux/lastbook.desktop $out/share/applications/lastbook.desktop
+    substituteInPlace $out/share/applications/lastbook.desktop \
+      --replace-fail "Exec=/usr/bin/lastbook" "Exec=lastbook"
+
+    python3 -I - packaging/icon/tile-1024.png $out/share/icons/hicolor <<'PY'
+    import sys
+    from pathlib import Path
+    from PIL import Image
+    src, out = Image.open(sys.argv[1]).convert('RGBA'), Path(sys.argv[2])
+    for n in (16, 24, 32, 48, 64, 128, 256, 512):
+        d = out / f'{n}x{n}' / 'apps'
+        d.mkdir(parents=True, exist_ok=True)
+        src.resize((n, n), Image.LANCZOS).save(d / 'lastbook.png', optimize=True)
+    PY
+
+    ${pythonEnv.interpreter} -I -m compileall -q -j $NIX_BUILD_CORES $opt
+
+    runHook postInstall
+  '';
+
+  # -I as upstream's launcher: PYTHON* variables and the user's site-packages stay out.
+  postFixup = ''
+    makeWrapper ${pythonEnv.interpreter} $out/bin/lastbook \
+      --unset NIX_PYTHONPATH \
+      "''${gappsWrapperArgs[@]}" \
+      --add-flags "-I -B $out/share/lastbook/lastbook.py"
+  '';
+
+  # setup/manifest-v1.json lists the downloadable packs, maps and model with
+  # their SHA-256s. Upstream's release pipeline generates it from files that are
+  # not in the repository, so take the one this release shipped with. Only the
+  # JSON is kept, so the substitute stays available after upstream prunes old
+  # .debs. The app still fetches and merges the live manifest during setup.
+  passthru.manifest = fetchurl {
+    name = "lastbook-${finalAttrs.version}-manifest-v1.json";
+    url = "https://downloads.lastbook.org/Lastbook_${finalAttrs.version}_amd64.deb";
+    downloadToTemp = true;
+    nativeBuildInputs = [ dpkg ];
+    postFetch = ''
+      dpkg-deb --fsys-tarfile "$downloadedFile" | tar -xO ./opt/lastbook/setup/manifest-v1.json > "$out"
+    '';
+    hash = "sha256-YAnfGgLexRCEalyLW74BpB1UE+447/NrqPBix0qj5K0=";
+  };
+
+  passthru.llm = callPackage ./lastbook-llm.nix {
+    lastbookSrc = finalAttrs.src;
+    inherit (finalAttrs) version;
+  };
+
+  meta = {
+    description = "Offline survival library with guides, manuals, videos, maps and an optional local AI";
+    homepage = "https://lastbook.org";
+    changelog = "https://github.com/Immortal-Protocols/lastbook/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ harvest316 ];
+    mainProgram = "lastbook";
+    platforms = lib.platforms.linux;
+  };
+})
