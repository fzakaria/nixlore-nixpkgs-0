From: "Mr.Banana Egg" <183596302+Mr-Banana-Egg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] fix_formating
Date: Thu, 19 Feb 2026 04:24:40 +0000
Message-ID: <491971.patch.6d6e356db0ab@nixpkgs.nixlore.dev>
In-Reply-To: <491971@nixpkgs.nixlore.dev>
References: <491971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491971/commits/6d6e356db0abf514e331962a645e0ca632876a38
X-GitHub-Login: Mr-Banana-Egg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtk-nocsd/package.nix | 70 ++++++++++++---------------
 1 file changed, 31 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/gt/gtk-nocsd/package.nix b/pkgs/by-name/gt/gtk-nocsd/package.nix
index 9a48b88fe819..40fcccf6f0be 100644
--- a/pkgs/by-name/gt/gtk-nocsd/package.nix
+++ b/pkgs/by-name/gt/gtk-nocsd/package.nix
@@ -1,53 +1,45 @@
 {
-stdenv,
-gtk3,
-libadwaita,
-glib,
-gobject-introspection,
-pkg-config,
-fetchFromGitea,
+  stdenv,
+  gtk3,
+  libadwaita,
+  glib,
+  gobject-introspection,
+  pkg-config,
+  fetchFromGitea,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "gtk-nocsd";
   # No real version using current commit as version.
   version = "1.5.0";
-src = fetchFromGitea {
-  domain = "codeberg.org";
-  owner = "MorsMortium";
-  repo = "GTK-NoCSD";
-  rev = "807bcbfc19e7970d0e842e99e444ce55a87b3b85";
-  hash = "sha256-5pCDNmN9i+5tsfx2n7WrgNyXA2lGYLuU0ZlsVv/yZ7E=";
-};
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "MorsMortium";
+    repo = "GTK-NoCSD";
+    rev = "807bcbfc19e7970d0e842e99e444ce55a87b3b85";
+    hash = "sha256-5pCDNmN9i+5tsfx2n7WrgNyXA2lGYLuU0ZlsVv/yZ7E=";
+  };
 
-nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [ pkg-config ];
 
-buildInputs = [
+  buildInputs = [
     gtk3
     libadwaita
     glib
     gobject-introspection
-];
-buildPhase = ''
-  runHook preBuild
-$CC -fPIC -shared ./Source/GTK-NoCSD.c -o libgtk-nocsd.so.0 \
-	-Wl,-soname,libgtk-nocsd.so.0 \
-	$(pkg-config --cflags libadwaita-1) \
-	$(pkg-config --cflags --libs gobject-2.0 gio-2.0)
-  runHook postBuild
-'';
-installPhase = ''
-  runHook preInstall
-  mkdir -p $out/lib
-  cp libgtk-nocsd.so.0 $out/lib/
-    runHook postInstall
+  ];
+  buildPhase = ''
+      runHook preBuild
+    $CC -fPIC -shared ./Source/GTK-NoCSD.c -o libgtk-nocsd.so.0 \
+    	-Wl,-soname,libgtk-nocsd.so.0 \
+    	$(pkg-config --cflags libadwaita-1) \
+    	$(pkg-config --cflags --libs gobject-2.0 gio-2.0)
+      runHook postBuild
+  '';
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib
+    cp libgtk-nocsd.so.0 $out/lib/
+      runHook postInstall
   '';
-meta = {
-    description = "An LD_PRELOAD library to disable CSD in GTK3/4, LibHandy, and LibAdwaita apps.";
-    homepage = "https://codeberg.org/MorsMortium/GTK-NoCSD.git";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ mr-banana-egg ];
-    platforms = [ "i686-linux" "x86_64-linux" ];
-  };
 }
-
