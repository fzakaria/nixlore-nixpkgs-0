From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starfetch: 0.0.4 -> 0.0.5
Date: Sat, 28 Nov 2026 12:41:29 +0000
Message-ID: <594558.patch.86b31b17abdb@nixpkgs.nixlore.dev>
In-Reply-To: <594558@nixpkgs.nixlore.dev>
References: <594558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594558/commits/86b31b17abdbcbe4722b09836a17b73b97cc6f2d
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starfetch/package.nix | 20 ++++++--------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/st/starfetch/package.nix b/pkgs/by-name/st/starfetch/package.nix
index ad7e1e96e783..9cd0fa5b2d07 100644
--- a/pkgs/by-name/st/starfetch/package.nix
+++ b/pkgs/by-name/st/starfetch/package.nix
@@ -6,31 +6,23 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "starfetch";
-  version = "0.0.4";
+  version = "0.0.5";
 
   src = fetchFromGitHub {
     owner = "Haruno19";
     repo = "starfetch";
     rev = finalAttrs.version;
-    sha256 = "sha256-I2M/FlLRkGtD2+GcK1l5+vFsb5tCb4T3UJTPxRx68Ww=";
+    sha256 = "sha256-Wv8rkNvBs1lkAYFI1fzP9ZEE9lkX0OCFazFNO+COMxY=";
   };
 
-  postPatch = ''
-    substituteInPlace src/starfetch.cpp --replace-fail /usr/local/ $out/
-  ''
-  + lib.optionalString stdenv.cc.isClang ''
+  postPatch = lib.optionalString stdenv.cc.isClang ''
     substituteInPlace makefile --replace-warn g++ clang++
   '';
 
-  installPhase = ''
-    runHook preInstall
+  makeFlags = [ "PREFIX=$(out)" ];
 
-    mkdir -p $out/bin
-    mkdir -p $out/share/starfetch
-    cp starfetch $out/bin/
-    cp -r res/* $out/share/starfetch/
-
-    runHook postInstall
+  preFixup = ''
+    mv $out/share/starfetch/starfetch $out/bin/starfetch
   '';
 
   meta = {
