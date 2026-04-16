From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] wily: fix build with gcc15
Date: Thu, 16 Apr 2026 10:30:56 +0000
Message-ID: <510553.patch.71303176a7a6@nixpkgs.nixlore.dev>
In-Reply-To: <510553@nixpkgs.nixlore.dev>
References: <510553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510553/commits/71303176a7a6e2c7706760cf23339094eea6b223
X-GitHub-Login: aiwao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wily/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wily/package.nix b/pkgs/by-name/wi/wily/package.nix
index fc4867590c7e..197f31c1baf4 100644
--- a/pkgs/by-name/wi/wily/package.nix
+++ b/pkgs/by-name/wi/wily/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchDebianPatch,
   libx11,
   libxt,
 }:
@@ -20,7 +21,16 @@ stdenv.mkDerivation (finalAttrs: {
     libxt
   ];
 
-  patches = [ ./fix-gcc14-build.patch ];
+  patches = [
+    ./fix-gcc14-build.patch
+    (fetchDebianPatch {
+      pname = "wily";
+      version = "0.13.42";
+      debianRevision = "4";
+      patch = "gcc-15.patch";
+      hash = "sha256-PZZvn2G/1a4Hk0CMVdDK09vyIN9yQ3X4ToCENwYujFA=";
+    })
+  ];
 
   preInstall = ''
     mkdir -p $out/bin
