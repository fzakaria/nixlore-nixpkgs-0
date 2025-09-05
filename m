From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psysh: move to by-name
Date: Fri, 05 Sep 2025 12:15:17 +0000
Message-ID: <440408.patch.da855a3b7834@nixpkgs.nixlore.dev>
In-Reply-To: <440408@nixpkgs.nixlore.dev>
References: <440408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440408/commits/da855a3b7834e7659a52970269645fd34e13df36
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psysh/package.nix             | 63 +++++++++++++++++++
 .../php-packages/psysh/default.nix            | 63 -------------------
 pkgs/top-level/php-packages.nix               |  3 +-
 3 files changed, 64 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/ps/psysh/package.nix
 delete mode 100644 pkgs/development/php-packages/psysh/default.nix

diff --git a/pkgs/by-name/ps/psysh/package.nix b/pkgs/by-name/ps/psysh/package.nix
new file mode 100644
index 000000000000..709efc36a5f4
--- /dev/null
+++ b/pkgs/by-name/ps/psysh/package.nix
@@ -0,0 +1,63 @@
+{
+  fetchFromGitHub,
+  fetchurl,
+  lib,
+  php,
+  versionCheckHook,
+}:
+
+let
+  pname = "psysh";
+  version = "0.12.7";
+
+  src = fetchFromGitHub {
+    owner = "bobthecow";
+    repo = "psysh";
+    tag = "v${version}";
+    hash = "sha256-dgMUz7lB1XoJ08UvF9XMZGVXYcFK9sNnSb+pcwfeoqQ=";
+  };
+
+  composerLock = fetchurl {
+    name = "composer.lock";
+    url = "https://github.com/bobthecow/psysh/releases/download/v${version}/composer-v${version}.lock";
+    hash = "sha256-JYJksHKyKKhU248hLPaNXFCh3X+5QiT8iNKzeGc1ZPw=";
+  };
+in
+php.buildComposerProject2 (finalAttrs: {
+  inherit
+    pname
+    version
+    src
+    ;
+
+  composerVendor = php.mkComposerVendor {
+    inherit
+      src
+      version
+      pname
+      composerLock
+      ;
+
+    preBuild = ''
+      composer config platform.php 7.4
+      composer require --no-update symfony/polyfill-iconv:1.31 symfony/polyfill-mbstring:1.31
+      composer require --no-update --dev roave/security-advisories:dev-latest
+      composer update --lock --no-install
+    '';
+
+    vendorHash = "sha256-8l5bQ+VnLOtPUspMN1f+iXo7LldPTuYqyrAeW2aVoH8=";
+  };
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    changelog = "https://github.com/bobthecow/psysh/releases/tag/v${finalAttrs.version}";
+    description = "PsySH is a runtime developer console, interactive debugger and REPL for PHP";
+    mainProgram = "psysh";
+    license = lib.licenses.mit;
+    homepage = "https://psysh.org/";
+    teams = [ lib.teams.php ];
+  };
+})
diff --git a/pkgs/development/php-packages/psysh/default.nix b/pkgs/development/php-packages/psysh/default.nix
deleted file mode 100644
index 709efc36a5f4..000000000000
--- a/pkgs/development/php-packages/psysh/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  fetchFromGitHub,
-  fetchurl,
-  lib,
-  php,
-  versionCheckHook,
-}:
-
-let
-  pname = "psysh";
-  version = "0.12.7";
-
-  src = fetchFromGitHub {
-    owner = "bobthecow";
-    repo = "psysh";
-    tag = "v${version}";
-    hash = "sha256-dgMUz7lB1XoJ08UvF9XMZGVXYcFK9sNnSb+pcwfeoqQ=";
-  };
-
-  composerLock = fetchurl {
-    name = "composer.lock";
-    url = "https://github.com/bobthecow/psysh/releases/download/v${version}/composer-v${version}.lock";
-    hash = "sha256-JYJksHKyKKhU248hLPaNXFCh3X+5QiT8iNKzeGc1ZPw=";
-  };
-in
-php.buildComposerProject2 (finalAttrs: {
-  inherit
-    pname
-    version
-    src
-    ;
-
-  composerVendor = php.mkComposerVendor {
-    inherit
-      src
-      version
-      pname
-      composerLock
-      ;
-
-    preBuild = ''
-      composer config platform.php 7.4
-      composer require --no-update symfony/polyfill-iconv:1.31 symfony/polyfill-mbstring:1.31
-      composer require --no-update --dev roave/security-advisories:dev-latest
-      composer update --lock --no-install
-    '';
-
-    vendorHash = "sha256-8l5bQ+VnLOtPUspMN1f+iXo7LldPTuYqyrAeW2aVoH8=";
-  };
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "--version";
-
-  meta = {
-    changelog = "https://github.com/bobthecow/psysh/releases/tag/v${finalAttrs.version}";
-    description = "PsySH is a runtime developer console, interactive debugger and REPL for PHP";
-    mainProgram = "psysh";
-    license = lib.licenses.mit;
-    homepage = "https://psysh.org/";
-    teams = [ lib.teams.php ];
-  };
-})
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 43f6263cb817..7f752445b5b2 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -255,12 +255,11 @@ lib.makeScope pkgs.newScope (
       phpstan = callPackage ../development/php-packages/phpstan { };
 
       psalm = callPackage ../development/php-packages/psalm { };
-
-      psysh = callPackage ../development/php-packages/psysh { };
     }
     // lib.optionalAttrs config.allowAliases {
       phpcbf = throw "`phpcbf` is now deprecated, use `php-codesniffer` instead which contains both `phpcs` and `phpcbf`.";
       phpcs = throw "`phpcs` is now deprecated, use `php-codesniffer` instead which contains both `phpcs` and `phpcbf`.";
+      psysh = throw "`php8${lib.versions.minor php.version}Packages.psysh` is now deprecated, use `psysh`";
     };
 
     # This is a set of PHP extensions meant to be used in php.buildEnv
