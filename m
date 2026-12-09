From: "Hubz" <duhubz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zzt-rust: init at 1.0.1
Date: Wed, 09 Dec 2026 23:37:57 +0000
Message-ID: <600096.patch.7e98fa98ab9e@nixpkgs.nixlore.dev>
In-Reply-To: <600096@nixpkgs.nixlore.dev>
References: <600096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600096/commits/7e98fa98ab9ef8d028e4fe4b438173f1215b3a3b
X-GitHub-Login: duhubz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Google Gemini 4 Neon)
---
 pkgs/by-name/zz/zzt-rust/package.nix | 112 +++++++++++++++++++++++++++
 1 file changed, 112 insertions(+)
 create mode 100644 pkgs/by-name/zz/zzt-rust/package.nix

diff --git a/pkgs/by-name/zz/zzt-rust/package.nix b/pkgs/by-name/zz/zzt-rust/package.nix
new file mode 100644
index 000000000000..fe33b6ec98c8
--- /dev/null
+++ b/pkgs/by-name/zz/zzt-rust/package.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  stdenv,
+  alsa-lib,
+  udev,
+  libxkbcommon,
+  wayland,
+  libx11,
+  libxcursor,
+  libxi,
+  libxrandr,
+  nix-update-script,
+  writeScript,
+  runtimeShell,
+}:
+
+rustPlatform.buildRustPackage (
+  finalAttrs:
+  let
+    # Kept in a separate derivation so the shebang, quoting, and `$@` survive.
+    launcher = writeScript "zzt-rust-launcher" ''
+      #!${runtimeShell}
+      if [ "$#" -eq 0 ]; then
+        set -- '@out@/share/zzt-rust/DEMO.ZZT'
+      fi
+      exec '@out@/bin/zzt-rust-unwrapped' "$@"
+    '';
+  in
+  {
+    pname = "zzt-rust";
+    version = "1.0.1";
+
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "duhubz";
+      repo = "zzt-rust";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-YndXVew9E6trNUnzID09BNAFsYxp3Rx2W4iMH42w0bg=";
+    };
+
+    cargoHash = "sha256-uJCGeOt8lriM2FE2+g3bXZGfJdbaZBUV8qqeosGGig0=";
+
+    nativeBuildInputs = [
+      pkg-config
+    ];
+
+    buildInputs =
+      lib.optionals stdenv.hostPlatform.isLinux [
+        alsa-lib
+        udev
+      ]
+      # bindgenHook supplies libclang for coreaudio-sys' bindgen on Darwin.
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [ rustPlatform.bindgenHook ];
+
+    postInstall = ''
+      mkdir -p "$out/share/zzt-rust"
+      install -m644 assets/ZZT.DAT "$out/share/zzt-rust/ZZT.DAT"
+      install -m644 reference/reconstruction-of-zzt/RES/DEMO.ZZT "$out/share/zzt-rust/DEMO.ZZT"
+      install -m644 reference/reconstruction-of-zzt/DOC/*.HLP "$out/share/zzt-rust/"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace packaging/linux/io.github.duhubz.zzt-rust.desktop \
+        --replace-fail "/usr/share/zzt-rust" "$out/share/zzt-rust"
+      install -Dm644 packaging/linux/io.github.duhubz.zzt-rust.desktop \
+        "$out/share/applications/io.github.duhubz.zzt-rust.desktop"
+
+      install -Dm644 packaging/linux/io.github.duhubz.zzt-rust.metainfo.xml \
+        "$out/share/metainfo/io.github.duhubz.zzt-rust.metainfo.xml"
+      install -Dm644 packaging/linux/io.github.duhubz.zzt-rust.svg \
+        "$out/share/icons/hicolor/scalable/apps/io.github.duhubz.zzt-rust.svg"
+      install -Dm644 packaging/linux/io.github.duhubz.zzt-rust.png \
+        "$out/share/icons/hicolor/256x256/apps/io.github.duhubz.zzt-rust.png"
+    '';
+
+    postFixup =
+      lib.optionalString stdenv.hostPlatform.isLinux ''
+        patchelf --add-rpath "${
+          lib.makeLibraryPath [
+            libxkbcommon
+            wayland
+            libx11
+            libxcursor
+            libxi
+            libxrandr
+          ]
+        }" "$out/bin/zzt-rust"
+      ''
+      + ''
+        # Without arguments zzt-rust looks for zzt.cfg/TOWN.ZZT in the working
+        # directory and ends up on a blank board. Default to the bundled demo
+        # world instead, while still passing through any explicit world or flag.
+        mv "$out/bin/zzt-rust" "$out/bin/zzt-rust-unwrapped"
+        install -m755 ${launcher} "$out/bin/zzt-rust"
+        substituteInPlace "$out/bin/zzt-rust" --replace-fail '@out@' "$out"
+      '';
+
+    passthru.updateScript = nix-update-script { };
+
+    meta = {
+      description = "Cross-platform Rust port of Tim Sweeney's 1991 DOS game ZZT 3.2";
+      homepage = "https://github.com/duhubz/zzt-rust";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ duhubz ];
+      mainProgram = "zzt-rust";
+      platforms = lib.platforms.unix;
+    };
+  }
+)
