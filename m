From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openroad: pin to boost192 to fix dbSta segfault
Date: Wed, 07 Oct 2026 17:29:48 +0000
Message-ID: <571439.patch.b858904fd156@nixpkgs.nixlore.dev>
In-Reply-To: <571439@nixpkgs.nixlore.dev>
References: <571439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571439/commits/b858904fd1569dc5a5bf3f4376b9a2a4bf3e68d0
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interim fix until the default boost is bumped to 1.92 (#571409, a mass
rebuild still pending review). openroad's default boost (1.91) + gcc16
segfaults in Boost.JSON's array allocator during dbSta's cell-usage
report test, breaking openroad and thus librelane. Fixed upstream in
Boost 1.92. Verified: openroad builds and passes its full CTest suite
(7631/7631) with this pin.

Assisted-by: Claude Code (claude-sonnet-5)
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w
---
 pkgs/by-name/op/openroad/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
index b5cf5f46a198..fbc293eadba1 100644
--- a/pkgs/by-name/op/openroad/package.nix
+++ b/pkgs/by-name/op/openroad/package.nix
@@ -18,7 +18,7 @@
   versionCheckHook,
 
   # buildInputs
-  boost,
+  boost192,
   cbc,
   cimg,
   clp,
@@ -66,7 +66,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    boost
+    # boost 1.91 + gcc16 segfaults in dbSta's Boost.JSON cell-usage report; fixed in 1.92.
+    # Drop this override once the default boost is bumped to 1.92 (see #571409).
+    boost192
     cbc
     cimg
     clp
@@ -151,7 +153,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "CMAKE_RULE_MESSAGES" false)
     (lib.cmakeFeature "TCL_HEADER" "${tcl}/include/tcl.h")
     (lib.cmakeFeature "TCL_LIBRARY" "${tcl}/lib/libtcl${stdenv.hostPlatform.extensions.sharedLibrary}")
-    (lib.cmakeFeature "BOOST_ROOT" "${boost}")
+    (lib.cmakeFeature "BOOST_ROOT" "${boost192}")
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-DBOOST_STACKTRACE_GNU_SOURCE_NOT_REQUIRED -Wno-error=deprecated-declarations")
