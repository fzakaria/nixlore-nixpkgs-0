From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpstan: 2.1.32 -> 2.1.34, switch to PHAR distribution, move to pkgs/by-name
Date: Mon, 19 Jan 2026 20:46:11 +0000
Message-ID: <481752.patch.6e09f075ebbe@nixpkgs.nixlore.dev>
In-Reply-To: <481752@nixpkgs.nixlore.dev>
References: <481752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481752/commits/6e09f075ebbe2d793c09837cd40796efb62c8cc3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpstan/package.nix           | 54 +++++++++++++++++++
 .../php-packages/phpstan/default.nix          | 40 --------------
 pkgs/top-level/php-packages.nix               |  3 +-
 3 files changed, 55 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/ph/phpstan/package.nix
 delete mode 100644 pkgs/development/php-packages/phpstan/default.nix

diff --git a/pkgs/by-name/ph/phpstan/package.nix b/pkgs/by-name/ph/phpstan/package.nix
new file mode 100644
index 000000000000..4b80a9c2c136
--- /dev/null
+++ b/pkgs/by-name/ph/phpstan/package.nix
@@ -0,0 +1,54 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  php,
+  versionCheckHook,
+  makeBinaryWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "phpstan";
+  version = "2.1.34";
+
+  src = fetchFromGitHub {
+    owner = "phpstan";
+    repo = "phpstan";
+    tag = finalAttrs.version;
+    hash = "sha256-/SSOLJiZunLDoxsKmVxICjymFLLu0aOXCTn2jNklTyA=";
+  };
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  postInstall = ''
+    install -D ./phpstan.phar $out/libexec/phpstan/phpstan.phar
+    makeWrapper ${lib.getExe php} $out/bin/phpstan \
+      --add-flags "$out/libexec/phpstan/phpstan.phar" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          php
+        ]
+      }
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    changelog = "https://github.com/phpstan/phpstan/releases/tag/${finalAttrs.version}";
+    description = "PHP Static Analysis Tool";
+    homepage = "https://github.com/phpstan/phpstan";
+    longDescription = ''
+      PHPStan focuses on finding errors in your code without actually
+      running it. It catches whole classes of bugs even before you write
+      tests for the code. It moves PHP closer to compiled languages in the
+      sense that the correctness of each line of the code can be checked
+      before you run the actual line.
+    '';
+    license = lib.licenses.mit;
+    mainProgram = "phpstan";
+    maintainers = [ lib.maintainers.patka ];
+  };
+})
diff --git a/pkgs/development/php-packages/phpstan/default.nix b/pkgs/development/php-packages/phpstan/default.nix
deleted file mode 100644
index 34104291c42d..000000000000
--- a/pkgs/development/php-packages/phpstan/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  php,
-  versionCheckHook,
-}:
-
-php.buildComposerProject2 (finalAttrs: {
-  pname = "phpstan";
-  version = "2.1.32";
-
-  src = fetchFromGitHub {
-    owner = "phpstan";
-    repo = "phpstan-src";
-    tag = finalAttrs.version;
-    hash = "sha256-fP+R22TN3I/Afn+N/6sqlYuN0GxTzPt3bSZjtFrkr1A=";
-  };
-
-  composerStrictValidation = false;
-  vendorHash = "sha256-NW5yx9jD7aXmqq9kzSNr/U1CkW0VN8qm0yHOQlxVi0c=";
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  meta = {
-    changelog = "https://github.com/phpstan/phpstan/releases/tag/${finalAttrs.version}";
-    description = "PHP Static Analysis Tool";
-    homepage = "https://github.com/phpstan/phpstan";
-    longDescription = ''
-      PHPStan focuses on finding errors in your code without actually
-      running it. It catches whole classes of bugs even before you write
-      tests for the code. It moves PHP closer to compiled languages in the
-      sense that the correctness of each line of the code can be checked
-      before you run the actual line.
-    '';
-    license = lib.licenses.mit;
-    mainProgram = "phpstan";
-    maintainers = [ lib.maintainers.patka ];
-  };
-})
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index b11347318543..bcbccf76333f 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -251,14 +251,13 @@ lib.makeScope pkgs.newScope (
 
       phpspy = callPackage ../development/php-packages/phpspy { };
 
-      phpstan = callPackage ../development/php-packages/phpstan { };
-
       psalm = callPackage ../development/php-packages/psalm { };
     }
     // lib.optionalAttrs config.allowAliases {
       deployer = throw "`php8${lib.versions.minor php.version}Packages.deployer` has been removed, use `deployer`";
       phpcbf = throw "`php8${lib.versions.minor php.version}Packages.phpcbf` has been removed, use `php-codesniffer` instead which contains both `phpcs` and `phpcbf`.";
       phpcs = throw "`php8${lib.versions.minor php.version}Packages.phpcs` has been removed, use `php-codesniffer` instead which contains both `phpcs` and `phpcbf`.";
+      phpstan = throw "`php8${lib.versions.minor php.version}Packages.phpstan` has been removed, use `phpstan` instead.";
       psysh = throw "`php8${lib.versions.minor php.version}Packages.psysh` has been removed, use `psysh`";
     };
 
