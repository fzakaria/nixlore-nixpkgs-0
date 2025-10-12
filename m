From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: add new test to check if `vendorHash` is stable with Composer updates
Date: Sun, 12 Oct 2025 18:19:49 +0000
Message-ID: <451422.patch.26a90db9b929@nixpkgs.nixlore.dev>
In-Reply-To: <451422@nixpkgs.nixlore.dev>
References: <451422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451422/commits/26a90db9b929107200d3d822d856473011b047bb
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/php/default.nix                     | 14 +++++++++++++
 pkgs/test/php/tests/stable-fods/composer.json | 13 ++++++++++++
 pkgs/test/php/tests/stable-fods/composer.lock | 20 +++++++++++++++++++
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/test/php/tests/stable-fods/composer.json
 create mode 100644 pkgs/test/php/tests/stable-fods/composer.lock

diff --git a/pkgs/test/php/default.nix b/pkgs/test/php/default.nix
index f2f129925f04..fccf617d332e 100644
--- a/pkgs/test/php/default.nix
+++ b/pkgs/test/php/default.nix
@@ -125,4 +125,18 @@ in
       checking "if second override is there"
       ${check (builtins.match ".*oAs-second.*" customPhp.unwrapped.postInstall != null)}
     '';
+
+  builder-check-stable-fods =
+    let
+      testPackage = php.buildComposerProject2 {
+        pname = "nix-stable-fods";
+        version = "1.0.0";
+        src = ./tests/stable-fods;
+        vendorHash = "sha256-EiBM9UZZ4yDleoMwfRqYCiGo791arF1AqAjEadPfhig=";
+      };
+    in
+    runTest "php-test-builder-check-stable-fods" ''
+      checking "if vendorHash stays the same for package: ${testPackage}"
+      ${check (testPackage.vendorHash == "sha256-EiBM9UZZ4yDleoMwfRqYCiGo791arF1AqAjEadPfhig=")}
+    '';
 }
diff --git a/pkgs/test/php/tests/stable-fods/composer.json b/pkgs/test/php/tests/stable-fods/composer.json
new file mode 100644
index 000000000000..b387a7d3ea89
--- /dev/null
+++ b/pkgs/test/php/tests/stable-fods/composer.json
@@ -0,0 +1,13 @@
+{
+  "name": "nix/stable-fods",
+  "description": "A trivial test package",
+  "license": "MIT",
+  "autoload": {
+    "psr-4": {
+      "Nix\\StableFods\\": "src/"
+    }
+  },
+  "require": {
+    "php": "^8"
+  }
+}
diff --git a/pkgs/test/php/tests/stable-fods/composer.lock b/pkgs/test/php/tests/stable-fods/composer.lock
new file mode 100644
index 000000000000..aba66bd79b7d
--- /dev/null
+++ b/pkgs/test/php/tests/stable-fods/composer.lock
@@ -0,0 +1,20 @@
+{
+    "_readme": [
+        "This file locks the dependencies of your project to a known state",
+        "Read more about it at https://getcomposer.org/doc/01-basic-usage.md#installing-dependencies",
+        "This file is @generated automatically"
+    ],
+    "content-hash": "31d8a19005597a9125930a1d3d888115",
+    "packages": [],
+    "packages-dev": [],
+    "aliases": [],
+    "minimum-stability": "stable",
+    "stability-flags": {},
+    "prefer-stable": false,
+    "prefer-lowest": false,
+    "platform": {
+        "php": "^8"
+    },
+    "platform-dev": {},
+    "plugin-api-version": "2.6.0"
+}
