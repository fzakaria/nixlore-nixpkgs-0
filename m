From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] js80p: init at 3.5.0
Date: Sun, 07 Dec 2025 04:56:37 +0000
Message-ID: <468617.patch.60f83748f858@nixpkgs.nixlore.dev>
In-Reply-To: <468617@nixpkgs.nixlore.dev>
References: <468617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468617/commits/60f83748f858ee5b21b6cb64dd77b7f0d0d4c453
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/js80p/package.nix | 90 +++++++++++++++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/js/js80p/package.nix

diff --git a/pkgs/by-name/js/js80p/package.nix b/pkgs/by-name/js/js80p/package.nix
new file mode 100644
index 000000000000..a4e1e3b9e1b8
--- /dev/null
+++ b/pkgs/by-name/js/js80p/package.nix
@@ -0,0 +1,90 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  symlinkJoin,
+  cairo,
+  libxcb,
+  libx11,
+  cppcheck,
+  zenity,
+  nix-update-script,
+
+  instructionSet ? "avx", # sse2 or avx
+}:
+let
+  arch = stdenv.targetPlatform.uname.processor;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "js80p";
+  version = "3.5.0";
+
+  src = fetchFromGitHub {
+    owner = "attilammagyar";
+    repo = "js80p";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RFaQJLk3Dj+ftRXfRizC62YtzlnR0PvbZFlBgCrUgiw=";
+  };
+
+  postPatch = ''
+    substituteInPlace make/linux-gpp.mk \
+      --replace-fail "/usr/bin/objcopy" "${stdenv.cc}/bin/objcopy"
+
+    substituteInPlace src/gui/xcb.cpp \
+      --replace-fail "/usr/bin/zenity" "${zenity}/bin/zenity"
+  '';
+
+  buildInputs = [
+    cairo
+    libx11
+    libxcb
+  ];
+
+  CPP_TARGET_PLATFORM = lib.getExe' stdenv.cc "c++";
+
+  SYS_LIB_PATH =
+    let
+      libraries = symlinkJoin {
+        name = "js80p-libs";
+        paths = [
+          cairo
+          libxcb
+        ];
+      };
+    in
+    "${libraries}/lib";
+
+  VERSION_STR = "v${finalAttrs.version}";
+  VERSION_INT = lib.replaceString "." "" finalAttrs.version;
+
+  CPP_DEV_PLATFORM = lib.getExe' stdenv.cc "c++";
+  CPPCHECK = lib.getExe' cppcheck "cppcheck";
+
+  NIX_CFLAGS_COMPILE = "-Wno-format-security";
+
+  installPhase = ''
+    mkdir -p $out/share/js80p
+    cp -r presets $out/share/js80p
+
+    mkdir -p $out/share/js80p/doc
+    cp README.md $out/share/js80p/doc
+
+    pushd dist
+      mkdir -p $out/lib/vst3
+      install -Dm755 js80p-dev-linux-${arch}-${instructionSet}-vst3_single_file/js80p.vst3 $out/lib/vst3/js80p.so
+
+      mkdir -p $out/lib/vst
+      cp -r js80p-dev-linux-${arch}-${instructionSet}-fst/js80p.so $out/lib/vst
+    popd
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "MIDI driven, performance oriented, versatile synthesizer";
+    homepage = "https://attilammagyar.github.io/js80p";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.mrtnvgr ];
+  };
+})
