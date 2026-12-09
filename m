From: "Hubz" <duhubz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] zzt-rust: address review feedback (unix platforms, Linux-only deps)
Date: Wed, 09 Dec 2026 23:37:58 +0000
Message-ID: <600096.patch.89b82347502e@nixpkgs.nixlore.dev>
In-Reply-To: <600096@nixpkgs.nixlore.dev>
References: <600096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600096/commits/89b82347502e4f6421b974ffa11cb0396b164be4
X-GitHub-Login: duhubz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209233758.c59AS9TBICeZ88BmsAB0BgU6HDLP7PuuZWUlBgGJFkA@z>

Assisted-by: OpenCode (Google Gemini 4 Neon)
---
 pkgs/by-name/zz/zzt-rust/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/zz/zzt-rust/package.nix b/pkgs/by-name/zz/zzt-rust/package.nix
index b62138d24637..64c46dccd993 100644
--- a/pkgs/by-name/zz/zzt-rust/package.nix
+++ b/pkgs/by-name/zz/zzt-rust/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
+  stdenv,
   alsa-lib,
   udev,
   libxkbcommon,
@@ -33,16 +34,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     udev
   ];
 
   postInstall = ''
-    install -Dm644 assets/ZZT.DAT "$out/share/zzt-rust/ZZT.DAT"
-    install -Dm644 reference/reconstruction-of-zzt/RES/DEMO.ZZT "$out/share/zzt-rust/DEMO.ZZT"
-    install -Dm644 reference/reconstruction-of-zzt/DOC/*.HLP -t "$out/share/zzt-rust/"
-
+    mkdir -p "$out/share/zzt-rust"
+    install -m644 assets/ZZT.DAT "$out/share/zzt-rust/ZZT.DAT"
+    install -m644 reference/reconstruction-of-zzt/RES/DEMO.ZZT "$out/share/zzt-rust/DEMO.ZZT"
+    install -m644 reference/reconstruction-of-zzt/DOC/*.HLP -t "$out/share/zzt-rust/"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace packaging/linux/io.github.duhubz.zzt-rust.desktop \
       --replace-fail "/usr/share/zzt-rust" "$out/share/zzt-rust"
     install -Dm644 packaging/linux/io.github.duhubz.zzt-rust.desktop \
@@ -56,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "$out/share/icons/hicolor/256x256/apps/io.github.duhubz.zzt-rust.png"
   '';
 
-  postFixup = ''
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchelf --add-rpath "${
       lib.makeLibraryPath [
         libxkbcommon
@@ -77,6 +80,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ duhubz ];
     mainProgram = "zzt-rust";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 })
