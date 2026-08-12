From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] tinyalsa: set updateScript
Date: Wed, 12 Aug 2026 10:55:30 +0000
Message-ID: <551819.patch.0bd88d4b5d34@nixpkgs.nixlore.dev>
In-Reply-To: <551819@nixpkgs.nixlore.dev>
References: <551819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551819/commits/0bd88d4b5d341189f6da3319e9607d92275a6aca
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinyalsa/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tinyalsa/package.nix b/pkgs/by-name/ti/tinyalsa/package.nix
index 809fcb47ffda..de827704e4c8 100644
--- a/pkgs/by-name/ti/tinyalsa/package.nix
+++ b/pkgs/by-name/ti/tinyalsa/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   testers,
+  unstableGitUpdater,
   fetchFromGitHub,
   meson,
   ninja,
@@ -33,9 +34,14 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
   ];
 
-  passthru.tests.pkg-config = testers.hasPkgConfigModules {
-    package = finalAttrs.finalPackage;
-    versionCheck = false;
+  passthru = {
+    updateScript = unstableGitUpdater {
+      tagPrefix = "v";
+    };
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = false;
+    };
   };
 
   meta = {
