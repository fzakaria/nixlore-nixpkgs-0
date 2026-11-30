From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] utf8proc: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 07:07:57 +0000
Message-ID: <595427.patch.9c910e78c522@nixpkgs.nixlore.dev>
In-Reply-To: <595427@nixpkgs.nixlore.dev>
References: <595427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595427/commits/9c910e78c5224809922ebe2f69ce6403c9508137
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ut/utf8proc/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ut/utf8proc/package.nix b/pkgs/by-name/ut/utf8proc/package.nix
index 75aa465d2e13..833ec8af39e8 100644
--- a/pkgs/by-name/ut/utf8proc/package.nix
+++ b/pkgs/by-name/ut/utf8proc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  testers,
   # passthru.tests
   tmux,
   fcft,
@@ -30,8 +31,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   passthru.tests = {
     inherit fcft tmux arrow-cpp;
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
   };
 
   meta = {
@@ -39,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://juliastrings.github.io/utf8proc/";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "libutf8proc" ];
+    cmakeConfigModules = [ "utf8proc" ];
     maintainers = [
       lib.maintainers.sternenseemann
     ];
