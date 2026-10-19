From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] criterion: declare passthru test for pkg-config modules
Date: Mon, 19 Oct 2026 12:36:27 +0000
Message-ID: <575983.patch.b6e057abcd5a@nixpkgs.nixlore.dev>
In-Reply-To: <575983@nixpkgs.nixlore.dev>
References: <575983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575983/commits/b6e057abcd5a1878780ae277ffce468462248dce
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/criterion/package.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cr/criterion/package.nix b/pkgs/by-name/cr/criterion/package.nix
index 8041ba5fc464..d410bff689d5 100644
--- a/pkgs/by-name/cr/criterion/package.nix
+++ b/pkgs/by-name/cr/criterion/package.nix
@@ -95,19 +95,25 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  passthru.tests.version =
-    let
-      tester = callPackage ./tests/001-version.nix { };
-    in
-    testers.testVersion {
-      package = criterion;
-      command = "${lib.getExe tester} --version";
-      version = "v${finalAttrs.version}";
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
     };
+    version =
+      let
+        tester = callPackage ./tests/001-version.nix { };
+      in
+      testers.testVersion {
+        package = criterion;
+        command = "${lib.getExe tester} --version";
+        version = "v${finalAttrs.version}";
+      };
+  };
 
   meta = {
     description = "Cross-platform C and C++ unit testing framework for the 21th century";
     homepage = "https://github.com/Snaipe/Criterion";
+    pkgConfigModules = [ "criterion" ];
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       thesola10
