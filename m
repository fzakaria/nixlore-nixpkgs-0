From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] poptracker: fix darwin build
Date: Thu, 19 Nov 2026 15:09:25 +0000
Message-ID: <590491.patch.08fd7065825e@nixpkgs.nixlore.dev>
In-Reply-To: <590491@nixpkgs.nixlore.dev>
References: <590491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590491/commits/08fd7065825eca518f8183c398b886b75e53f567
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/po/poptracker/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
index f5d4e028df7f..163f37c43086 100644
--- a/pkgs/by-name/po/poptracker/package.nix
+++ b/pkgs/by-name/po/poptracker/package.nix
@@ -37,6 +37,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  # brew_prefix is only printed
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace meson.build \
+      --replace-fail "run_command('brew', '--prefix', check : true).stdout().strip()" "'''"
+  '';
+
   nativeBuildInputs = [
     copyDesktopItems
     makeBinaryWrapper
@@ -59,6 +65,9 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     # LTO objects in the bundled static liblua are not indexed by the plain `ar` meson uses here
     (lib.mesonBool "auto-lto" false)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.mesonOption "macos-deplyment-target" stdenv.hostPlatform.darwinMinVersion)
   ];
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
@@ -87,10 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     ln -sf ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/poptracker/assets/cacert.pem
     wrapProgram $out/bin/poptracker --prefix PATH : ${
-      lib.makeBinPath [
-        which
-        kdePackages.kdialog
-      ]
+      lib.makeBinPath ([ which ] ++ lib.optionals stdenv.hostPlatform.isLinux [ kdePackages.kdialog ])
     }
     mkdir -p $out/share/icons/hicolor/{64x64,512x512}/apps
     ln -s $out/share/poptracker/assets/icon.png $out/share/icons/hicolor/64x64/apps/poptracker.png
