From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deployer: move to by-name
Date: Sun, 07 Sep 2025 19:14:59 +0000
Message-ID: <441015.patch.c670edba2576@nixpkgs.nixlore.dev>
In-Reply-To: <441015@nixpkgs.nixlore.dev>
References: <441015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441015/commits/c670edba257640871eef05f7bcd72a7886317f58
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deployer/package.nix          | 28 +++++++++++++++++++
 .../php-packages/deployer/default.nix         | 28 -------------------
 pkgs/top-level/php-packages.nix               |  3 +-
 3 files changed, 29 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/by-name/de/deployer/package.nix
 delete mode 100644 pkgs/development/php-packages/deployer/default.nix

diff --git a/pkgs/by-name/de/deployer/package.nix b/pkgs/by-name/de/deployer/package.nix
new file mode 100644
index 000000000000..c75b5e1d27a7
--- /dev/null
+++ b/pkgs/by-name/de/deployer/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  php,
+  fetchFromGitHub,
+}:
+
+php.buildComposerProject2 (finalAttrs: {
+  pname = "deployer";
+  version = "7.5.12";
+
+  src = fetchFromGitHub {
+    owner = "deployphp";
+    repo = "deployer";
+    rev = "7b108897baa94b8ac438c821ec1fb815d95eba77";
+    hash = "sha256-wtkixHexsJNKsLnnlHssh0IzxwWYMPKDcaf/D0zUNKk=";
+  };
+
+  vendorHash = "sha256-0uBI30n31W0eDVA9/W366O0Qo2jWZBqEL+YbJx4J7P0=";
+
+  meta = {
+    changelog = "https://github.com/deployphp/deployer/releases/tag/v${finalAttrs.version}";
+    description = "PHP deployment tool with support for popular frameworks out of the box";
+    homepage = "https://deployer.org/";
+    license = lib.licenses.mit;
+    mainProgram = "dep";
+    teams = [ lib.teams.php ];
+  };
+})
diff --git a/pkgs/development/php-packages/deployer/default.nix b/pkgs/development/php-packages/deployer/default.nix
deleted file mode 100644
index c75b5e1d27a7..000000000000
--- a/pkgs/development/php-packages/deployer/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  php,
-  fetchFromGitHub,
-}:
-
-php.buildComposerProject2 (finalAttrs: {
-  pname = "deployer";
-  version = "7.5.12";
-
-  src = fetchFromGitHub {
-    owner = "deployphp";
-    repo = "deployer";
-    rev = "7b108897baa94b8ac438c821ec1fb815d95eba77";
-    hash = "sha256-wtkixHexsJNKsLnnlHssh0IzxwWYMPKDcaf/D0zUNKk=";
-  };
-
-  vendorHash = "sha256-0uBI30n31W0eDVA9/W366O0Qo2jWZBqEL+YbJx4J7P0=";
-
-  meta = {
-    changelog = "https://github.com/deployphp/deployer/releases/tag/v${finalAttrs.version}";
-    description = "PHP deployment tool with support for popular frameworks out of the box";
-    homepage = "https://deployer.org/";
-    license = lib.licenses.mit;
-    mainProgram = "dep";
-    teams = [ lib.teams.php ];
-  };
-})
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 62e415bcd610..f9180f44b37a 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -230,8 +230,6 @@ lib.makeScope pkgs.newScope (
 
       cyclonedx-php-composer = callPackage ../development/php-packages/cyclonedx-php-composer { };
 
-      deployer = callPackage ../development/php-packages/deployer { };
-
       grumphp = callPackage ../development/php-packages/grumphp { };
 
       phan = callPackage ../development/php-packages/phan { };
@@ -257,6 +255,7 @@ lib.makeScope pkgs.newScope (
       psalm = callPackage ../development/php-packages/psalm { };
     }
     // lib.optionalAttrs config.allowAliases {
+      deployer = throw "`php8${lib.versions.minor php.version}Packages.deployer` has been removed, use `deployer`";
       phpcbf = throw "`php8${lib.versions.minor php.version}Packages.phpcbf` has been removed, use `php-codesniffer` instead which contains both `phpcs` and `phpcbf`.";
       phpcs = throw "`php8${lib.versions.minor php.version}Packages.phpcs` has been removed, use `php-codesniffer` instead which contains both `phpcs` and `phpcbf`.";
       psysh = throw "`php8${lib.versions.minor php.version}Packages.psysh` has been removed, use `psysh`";
