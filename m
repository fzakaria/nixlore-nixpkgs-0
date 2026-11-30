From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mutest: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 16:08:12 +0000
Message-ID: <595640.patch.c8242419c0c3@nixpkgs.nixlore.dev>
In-Reply-To: <595640@nixpkgs.nixlore.dev>
References: <595640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595640/commits/c8242419c0c324bd7fa816ba814211d86fedc16f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/mu/mutest/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/mutest/package.nix b/pkgs/by-name/mu/mutest/package.nix
index f6d8a74c8e70..1e949b350b54 100644
--- a/pkgs/by-name/mu/mutest/package.nix
+++ b/pkgs/by-name/mu/mutest/package.nix
@@ -4,10 +4,11 @@
   fetchFromGitHub,
   meson,
   ninja,
+  testers,
   unstableGitUpdater,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mutest";
   version = "0-unstable-2023-02-24";
 
@@ -20,7 +21,7 @@ stdenv.mkDerivation {
     owner = "ebassi";
     repo = "mutest";
     rev = "18a20071773f7c4b75e82a931ef9b916b273b3e5";
-    sha256 = "z0kASte0/I48Fgxhblu24MjGHidWomhfFOhfStGtPn4=";
+    hash = "sha256-z0kASte0/I48Fgxhblu24MjGHidWomhfFOhfStGtPn4=";
   };
 
   nativeBuildInputs = [
@@ -30,8 +31,12 @@ stdenv.mkDerivation {
 
   doCheck = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   passthru = {
     updateScript = unstableGitUpdater { };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   meta = {
@@ -40,5 +45,6 @@ stdenv.mkDerivation {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jtojnar ];
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "mutest-1" ];
   };
-}
+})
