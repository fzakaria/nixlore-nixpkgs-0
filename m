From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otfcc: unbreak
Date: Sat, 23 May 2026 13:45:43 +0000
Message-ID: <523361.patch.12c8c51ddd12@nixpkgs.nixlore.dev>
In-Reply-To: <523361@nixpkgs.nixlore.dev>
References: <523361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523361/commits/12c8c51ddd12ce6fcd1c78a546086c52f35121ef
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otfcc/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ot/otfcc/package.nix b/pkgs/by-name/ot/otfcc/package.nix
index 4ff438888896..6f7b69697197 100644
--- a/pkgs/by-name/ot/otfcc/package.nix
+++ b/pkgs/by-name/ot/otfcc/package.nix
@@ -24,6 +24,11 @@ stdenv.mkDerivation rec {
     ./move-makefiles.patch
   ];
 
+  postPatch = ''
+    substituteInPlace premake5.lua \
+      --replace-fail 'flags { "StaticRuntime" }' 'staticruntime "On"'
+  '';
+
   buildFlags = lib.optionals stdenv.hostPlatform.isAarch64 [ "config=release_arm" ];
 
   installPhase = ''
@@ -39,11 +44,5 @@ stdenv.mkDerivation rec {
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ ttuegel ];
-    # Build fails on all platforms with
-    #        > configure flags: gmake
-    #   > ** Warning: action 'xcode4' sets 'os' field, which is deprecated, use 'targetos' instead.
-    #   > Error: invalid value 'StaticRuntime' for flags
-    broken = true;
   };
-
 }
