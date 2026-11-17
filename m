From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vnstat: add withImageOutput option
Date: Tue, 17 Nov 2026 07:44:57 +0000
Message-ID: <589375.patch.9efa7566347b@nixpkgs.nixlore.dev>
In-Reply-To: <589375@nixpkgs.nixlore.dev>
References: <589375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589375/commits/9efa7566347b505f5cefb0fcc72b7319981384a6
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vn/vnstat/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vn/vnstat/package.nix b/pkgs/by-name/vn/vnstat/package.nix
index bc4573c1b495..ebb7ee7f1231 100644
--- a/pkgs/by-name/vn/vnstat/package.nix
+++ b/pkgs/by-name/vn/vnstat/package.nix
@@ -8,6 +8,8 @@
   sqlite,
   check,
   nixosTests,
+
+  withImageOutput ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,11 +33,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
+  configureFlags = [
+    (lib.enableFeature withImageOutput "image-output")
+  ];
+
   buildInputs = [
-    gd
     ncurses
     sqlite
-  ];
+  ]
+  ++ lib.optional withImageOutput gd;
 
   checkInputs = [ check ];
 
