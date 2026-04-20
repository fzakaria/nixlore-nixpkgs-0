From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/31] svp: switch to `_7zz`
Date: Mon, 20 Apr 2026 18:54:30 +0000
Message-ID: <511832.patch.a91aa7656a02@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/a91aa7656a0284fe3c386f6a71a437ff993102e8
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/svp/package.nix b/pkgs/by-name/sv/svp/package.nix
index 02ffe3e53ee1..6532a15b8103 100644
--- a/pkgs/by-name/sv/svp/package.nix
+++ b/pkgs/by-name/sv/svp/package.nix
@@ -17,7 +17,7 @@
   libx11,
   systemdLibs,
   openssl,
-  p7zip,
+  _7zz,
 }:
 let
   mpvForSVP = callPackage ./mpv.nix { };
@@ -67,7 +67,7 @@ let
     };
 
     nativeBuildInputs = [
-      p7zip
+      _7zz
     ];
     dontFixup = true;
 
@@ -85,7 +85,7 @@ let
     installPhase = ''
       mkdir -p $out/opt
       for f in "installer/"*.7z; do
-        7z -bd -bb0 -y x -o"$out/opt/" "$f" || true
+        7zz -bd -bb0 -y x -o"$out/opt/" "$f" || true
       done
 
       for SIZE in 32 48 64 128; do
