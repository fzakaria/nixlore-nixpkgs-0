From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] confclerk: enable darwin support
Date: Wed, 06 May 2026 12:04:13 +0000
Message-ID: <517287.patch.8dc340217f29@nixpkgs.nixlore.dev>
In-Reply-To: <517287@nixpkgs.nixlore.dev>
References: <517287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517287/commits/8dc340217f29fb834d0062111331b5b4ee0c054c
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/confclerk/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/confclerk/package.nix b/pkgs/by-name/co/confclerk/package.nix
index 12b675d08bc4..16d644897588 100644
--- a/pkgs/by-name/co/confclerk/package.nix
+++ b/pkgs/by-name/co/confclerk/package.nix
@@ -21,16 +21,25 @@ stdenv.mkDerivation rec {
     libsForQt5.wrapQtAppsHook
   ];
 
-  postInstall = ''
-    mkdir -p $out/bin
-    mv $out/confclerk $out/bin/
-  '';
+  postInstall =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        mkdir -p $out/Applications
+        mv $out/confclerk.app $out/Applications/
+        mkdir -p $out/bin
+        ln -s ../Applications/confclerk.app/Contents/MacOS/confclerk $out/bin/confclerk
+      ''
+    else
+      ''
+        mkdir -p $out/bin
+        mv $out/confclerk $out/bin/
+      '';
 
   meta = {
     description = "Offline conference schedule viewer";
     mainProgram = "confclerk";
     homepage = "http://www.toastfreeware.priv.at/confclerk";
     license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
