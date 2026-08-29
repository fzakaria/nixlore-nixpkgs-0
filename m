From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] orc: refactor mesonFlags
Date: Sat, 29 Aug 2026 13:09:10 +0000
Message-ID: <557688.patch.075f08ee5b79@nixpkgs.nixlore.dev>
In-Reply-To: <557688@nixpkgs.nixlore.dev>
References: <557688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557688/commits/075f08ee5b796bd910c11ee50cacbbe55779ce72
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orc/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/or/orc/package.nix b/pkgs/by-name/or/orc/package.nix
index 5468b74b990a..3b051a42f506 100644
--- a/pkgs/by-name/or/orc/package.nix
+++ b/pkgs/by-name/or/orc/package.nix
@@ -41,12 +41,13 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i '/memcpy_speed/d' testsuite/meson.build
   '';
 
-  mesonFlags = [
-    (lib.mesonEnable "examples" false)
-    (lib.mesonEnable "benchmarks" false)
-    (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)
-    (lib.mesonEnable "hotdoc" buildDevDoc)
-  ];
+  mesonFlags = lib.mapAttrsToList lib.mesonEnable {
+    examples = false;
+    benchmarks = false;
+    tests = finalAttrs.finalPackage.doCheck;
+    hotdoc = buildDevDoc;
+    tools = true;
+  };
 
   nativeBuildInputs = [
     meson
