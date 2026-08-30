From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] poetryPlugins.poeblix: rename from poetry-plugin-poeblix
Date: Sun, 30 Aug 2026 05:22:31 +0000
Message-ID: <557910.patch.4509f65e1cfe@nixpkgs.nixlore.dev>
In-Reply-To: <557910@nixpkgs.nixlore.dev>
References: <557910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557910/commits/4509f65e1cfedfbfee7953d3a69b473a3acd0136
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poetry/package.nix            |  2 +-
 pkgs/by-name/po/poetry/plugins/poeblix.nix    | 38 +++++++++++++++++++
 .../poetry/plugins/poetry-plugin-poeblix.nix  | 38 -------------------
 3 files changed, 39 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/po/poetry/plugins/poeblix.nix
 delete mode 100644 pkgs/by-name/po/poetry/plugins/poetry-plugin-poeblix.nix

diff --git a/pkgs/by-name/po/poetry/package.nix b/pkgs/by-name/po/poetry/package.nix
index 24c1f88ab5c1..516ebab8c428 100644
--- a/pkgs/by-name/po/poetry/package.nix
+++ b/pkgs/by-name/po/poetry/package.nix
@@ -37,11 +37,11 @@ let
 
   plugins =
     ps: with ps; {
+      poeblix = callPackage ./plugins/poeblix.nix { };
       poetry-audit-plugin = callPackage ./plugins/poetry-audit-plugin.nix { };
       poetry-plugin-export = callPackage ./plugins/poetry-plugin-export.nix { };
       poetry-plugin-up = callPackage ./plugins/poetry-plugin-up.nix { };
       poetry-plugin-migrate = callPackage ./plugins/poetry-plugin-migrate.nix { };
-      poetry-plugin-poeblix = callPackage ./plugins/poetry-plugin-poeblix.nix { };
       poetry-plugin-shell = callPackage ./plugins/poetry-plugin-shell.nix { };
     };
 
diff --git a/pkgs/by-name/po/poetry/plugins/poeblix.nix b/pkgs/by-name/po/poetry/plugins/poeblix.nix
new file mode 100644
index 000000000000..02a54631f7e6
--- /dev/null
+++ b/pkgs/by-name/po/poetry/plugins/poeblix.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+}:
+
+buildPythonPackage rec {
+  pname = "poeblix";
+  version = "0.10.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "spoorn";
+    repo = "poeblix";
+    tag = version;
+    hash = "sha256-TKadEOk9kM3ZYsQmE2ftzjHNGNKI17p0biMr+Nskigs=";
+  };
+
+  postPatch = ''
+    sed -i '/poetry =/d' pyproject.toml
+  '';
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  doCheck = false;
+  pythonImportsCheck = [ "poeblix" ];
+
+  meta = {
+    changelog = "https://github.com/spoorn/poeblix/releases/tag/${lib.removePrefix "refs/tags/" src.rev}";
+    description = "Poetry Plugin that adds various features that extend the poetry command such as building wheel files with locked dependencies, and validations of wheel/docker containers";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/spoorn/poeblix";
+    maintainers = with lib.maintainers; [ hennk ];
+  };
+}
diff --git a/pkgs/by-name/po/poetry/plugins/poetry-plugin-poeblix.nix b/pkgs/by-name/po/poetry/plugins/poetry-plugin-poeblix.nix
deleted file mode 100644
index 22e7dbd85c68..000000000000
--- a/pkgs/by-name/po/poetry/plugins/poetry-plugin-poeblix.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  poetry-core,
-}:
-
-buildPythonPackage rec {
-  pname = "poetry-plugin-poeblix";
-  version = "0.10.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "spoorn";
-    repo = "poeblix";
-    tag = version;
-    hash = "sha256-TKadEOk9kM3ZYsQmE2ftzjHNGNKI17p0biMr+Nskigs=";
-  };
-
-  postPatch = ''
-    sed -i '/poetry =/d' pyproject.toml
-  '';
-
-  nativeBuildInputs = [
-    poetry-core
-  ];
-
-  doCheck = false;
-  pythonImportsCheck = [ "poeblix" ];
-
-  meta = {
-    changelog = "https://github.com/spoorn/poeblix/releases/tag/${lib.removePrefix "refs/tags/" src.rev}";
-    description = "Poetry Plugin that adds various features that extend the poetry command such as building wheel files with locked dependencies, and validations of wheel/docker containers";
-    license = lib.licenses.mit;
-    homepage = "https://github.com/spoorn/poeblix";
-    maintainers = with lib.maintainers; [ hennk ];
-  };
-}
