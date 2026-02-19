From: "Mr.Banana Egg" <183596302+Mr-Banana-Egg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fix-format
Date: Thu, 19 Feb 2026 04:24:41 +0000
Message-ID: <491971.patch.470e17eb12a3@nixpkgs.nixlore.dev>
In-Reply-To: <491971@nixpkgs.nixlore.dev>
References: <491971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491971/commits/470e17eb12a373c5031cc305fe35aaab4ed0f14e
X-GitHub-Login: Mr-Banana-Egg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtk-nocsd/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gt/gtk-nocsd/package.nix b/pkgs/by-name/gt/gtk-nocsd/package.nix
index 40fcccf6f0be..58e0178a79fa 100644
--- a/pkgs/by-name/gt/gtk-nocsd/package.nix
+++ b/pkgs/by-name/gt/gtk-nocsd/package.nix
@@ -29,12 +29,9 @@ stdenv.mkDerivation {
     gobject-introspection
   ];
   buildPhase = ''
-      runHook preBuild
-    $CC -fPIC -shared ./Source/GTK-NoCSD.c -o libgtk-nocsd.so.0 \
-    	-Wl,-soname,libgtk-nocsd.so.0 \
-    	$(pkg-config --cflags libadwaita-1) \
-    	$(pkg-config --cflags --libs gobject-2.0 gio-2.0)
-      runHook postBuild
+    runHook preBuild
+    gcc -fPIC -shared ./Source/GTK-NoCSD.c -o libgtk-nocsd.so.0 -Wl,-soname,libgtk-nocsd.so.0 $(pkg-config --cflags libadwaita-1) $(pkg-config --cflags --libs gobject-2.0 gio-2.0)
+    runHook postBuild
   '';
   installPhase = ''
     runHook preInstall
