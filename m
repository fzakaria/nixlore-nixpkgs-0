From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spandsp: enable __structuredAttrs, modernize
Date: Fri, 04 Dec 2026 21:57:59 +0000
Message-ID: <597682.patch.117c62182eec@nixpkgs.nixlore.dev>
In-Reply-To: <597682@nixpkgs.nixlore.dev>
References: <597682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597682/commits/117c62182eec88052dafe53aa45c6a4226e0bbb9
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/libraries/spandsp/common.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/spandsp/common.nix b/pkgs/development/libraries/spandsp/common.nix
index ebe403b7bbe0..f6d919424086 100644
--- a/pkgs/development/libraries/spandsp/common.nix
+++ b/pkgs/development/libraries/spandsp/common.nix
@@ -16,6 +16,7 @@
   sox_ng,
   util-linux,
   which,
+  testers,
 }:
 
 {
@@ -68,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = [
     autoconf
@@ -220,13 +222,19 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
+  passthru.tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+
   meta = {
     description = "Portable and modular SIP User-Agent with audio and video support";
     homepage = "https://github.com/freeswitch/spandsp";
     platforms = with lib.platforms; unix;
     maintainers = with lib.maintainers; [ misuzu ];
     teams = [ lib.teams.ngi ];
-    license = lib.licenses.gpl2;
+    license = with lib.licenses; [
+      lgpl21Only # libspandsp
+      gpl2Only # libspandsp-sim
+    ];
+    pkgConfigModules = [ "spandsp" ];
     downloadPage = "https://github.com/freeswitch/spandsp";
   };
 })
