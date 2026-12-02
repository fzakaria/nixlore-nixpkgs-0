From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] stormlib: unbreak on darwin
Date: Wed, 02 Dec 2026 07:37:32 +0000
Message-ID: <596464.patch.a1f9f08a97d4@nixpkgs.nixlore.dev>
In-Reply-To: <596464@nixpkgs.nixlore.dev>
References: <596464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596464/commits/a1f9f08a97d4b4f43661bad50c7204b28e079b48
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/st/stormlib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stormlib/package.nix b/pkgs/by-name/st/stormlib/package.nix
index 99a4ee90d9af..de23a5f0826c 100644
--- a/pkgs/by-name/st/stormlib/package.nix
+++ b/pkgs/by-name/st/stormlib/package.nix
@@ -47,8 +47,9 @@ stdenv.mkDerivation (finalAttrs: {
   );
 
   postPatch = ''
+    # Install standard lib/ and include/ instead of a macOS .framework bundle
     substituteInPlace CMakeLists.txt \
-      --replace-fail "FRAMEWORK DESTINATION /Library/Frameworks" "FRAMEWORK DESTINATION Library/Frameworks"
+      --replace-fail "PROPERTIES FRAMEWORK true" "PROPERTIES FRAMEWORK false"
   '';
 
   meta = {
@@ -59,6 +60,5 @@ stdenv.mkDerivation (finalAttrs: {
       aanderse
     ];
     platforms = lib.platforms.all;
-    broken = stdenv.hostPlatform.isDarwin; # installation directory mismatch
   };
 })
