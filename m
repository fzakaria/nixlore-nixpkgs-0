From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] botan: windows -> windowsPackages
Date: Wed, 17 Sep 2025 21:40:20 +0000
Message-ID: <443874.patch.08c5ef679917@nixpkgs.nixlore.dev>
In-Reply-To: <443874@nixpkgs.nixlore.dev>
References: <443874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443874/commits/08c5ef679917b672c523d61c0189ce0a0e4eff9e
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/botan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/botan/default.nix b/pkgs/development/libraries/botan/default.nix
index acf68d135c38..b8918182c6e5 100644
--- a/pkgs/development/libraries/botan/default.nix
+++ b/pkgs/development/libraries/botan/default.nix
@@ -12,7 +12,7 @@
   esdm,
   tpm2-tss,
   static ? stdenv.hostPlatform.isStatic, # generates static libraries *only*
-  windows,
+  windowsPackages,
 
   # build ESDM RNG plugin
   withEsdm ? false,
@@ -81,7 +81,7 @@ let
         esdm
       ]
       ++ lib.optionals (stdenv.hostPlatform.isMinGW) [
-        windows.pthreads
+        windowsPackages.pthreads
       ];
 
       buildTargets = [
