From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sameboy: add darwin support
Date: Wed, 21 Oct 2026 22:52:33 +0000
Message-ID: <577087.patch.e636df35188c@nixpkgs.nixlore.dev>
In-Reply-To: <577087@nixpkgs.nixlore.dev>
References: <577087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577087/commits/e636df35188c5bd8834224a9635376cf29f40702
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5 (claude-opus-5-5)
---
 pkgs/by-name/sa/sameboy/package.nix | 38 ++++++++++++++++++++++++++---
 1 file changed, 34 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sa/sameboy/package.nix b/pkgs/by-name/sa/sameboy/package.nix
index 832dc4ddbe16..bac1bed330e4 100644
--- a/pkgs/by-name/sa/sameboy/package.nix
+++ b/pkgs/by-name/sa/sameboy/package.nix
@@ -30,20 +30,29 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Yz/rNoviuM8uFI53TABf+RqGk0M47GMN9MkhIpwajE8=";
   };
 
-  postPatch = ''
+  postPatch = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     substituteInPlace SDL/open_dialog/gtk.c \
       --replace-fail '"libgtk-3.so"' '"${lib.getLib gtk3}/lib/libgtk-3.so"'
   '';
 
   nativeBuildInputs = [
+    rgbds
+  ]
+  # glib and wrapGAppsHook3 are needed to make the Open ROM menu work.
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     glib
     pkg-config
-    rgbds
     wrapGAppsHook3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # The Makefile doesn't use pkg-config on macOS; it asks sdl2-config instead.
+    SDL2
   ];
 
   buildInputs = [
     SDL2
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libGL
     libpng
     gdk-pixbuf
@@ -52,16 +61,37 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [
     "CONF=release"
+    # Also sets DATA_DIR, where Sameboy finds shaders/palettes/boot roms
     "FREEDESKTOP=true"
     "PREFIX=${placeholder "out"}"
     "DESTDIR=/"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # The Makefile looks for the SDK through xcodebuild or the Command Line Tools.
+    "SYSROOT=$(SDKROOT)"
+    # Leave stripping and ad-hoc signing to stdenv.
+    "STRIP=true"
+    "CODESIGN=true"
   ];
 
+  # The default macOS target is the Xcode-only Cocoa app, and the install
+  # target needs the Linux-only thumbnailer, so build the SDL frontend only.
+  buildFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "sdl" ];
+
   doCheck = true;
   nativeCheckInputs = [ perl ];
   postCheck = "sh .github/actions/sanity_tests.sh";
 
-  postInstall = ''
+  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    runHook preInstall
+
+    install -Dm755 build/bin/SDL/sameboy $out/bin/sameboy
+    (cd build/bin/SDL && find . ! -name sameboy -type f -exec install -Dm644 {} $out/share/sameboy/{} \;)
+
+    runHook postInstall
+  '';
+
+  postInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     substituteInPlace $out/share/thumbnailers/sameboy.thumbnailer \
       --replace-fail "TryExec=sameboy-thumbnailer" "TryExec=$out/bin/sameboy-thumbnailer" \
       --replace-fail "Exec=sameboy-thumbnailer" "Exec=$out/bin/sameboy-thumbnailer"
@@ -96,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/LIJI32/SameBoy/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ NieDzejkob ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     mainProgram = "sameboy";
   };
 })
