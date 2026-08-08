From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.clikit: drop
Date: Sat, 08 Aug 2026 16:28:39 +0000
Message-ID: <550529.patch.910a4cc09974@nixpkgs.nixlore.dev>
In-Reply-To: <550529@nixpkgs.nixlore.dev>
References: <550529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550529/commits/910a4cc099748544ec8b0f93fd0050751c9905a1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clikit/default.nix         | 49 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 51 deletions(-)
 delete mode 100644 pkgs/development/python-modules/clikit/default.nix

diff --git a/pkgs/development/python-modules/clikit/default.nix b/pkgs/development/python-modules/clikit/default.nix
deleted file mode 100644
index 460a04dcf981..000000000000
--- a/pkgs/development/python-modules/clikit/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  crashtest,
-  fetchFromGitHub,
-  pastel,
-  poetry-core,
-  pylev,
-  pytest-mock,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "clikit";
-  version = "0.6.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "sdispater";
-    repo = "clikit";
-    tag = version;
-    hash = "sha256-xAsUNhVQBjtSFHyjjnicAKRC3+Tdn3AdGDUYhmOOIdA=";
-  };
-
-  pythonRelaxDeps = [ "crashtest" ];
-
-  build-system = [ poetry-core ];
-
-  dependencies = [
-    crashtest
-    pastel
-    pylev
-  ];
-
-  nativeCheckInputs = [
-    pytest-mock
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "clikit" ];
-
-  meta = {
-    description = "Group of utilities to build beautiful and testable command line interfaces";
-    homepage = "https://github.com/sdispater/clikit";
-    changelog = "https://github.com/sdispater/clikit/blob/${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ jakewaksbaum ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 6517c63514f1..2032b3fd9bc2 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -163,6 +163,7 @@ mapAliases {
   chromeprint = throw "'chromaprint' was removed as it depended on m2r which was removed."; # Added 2026-05-27
   cirq-rigetti = throw "cirq-rigetti was removed because it is no longer provided by upstream"; # added 2025-09-13
   class-registry = throw "'class-registry' has been renamed to/replaced by 'phx-class-registry'"; # Converted to throw 2025-10-29
+  clikit = throw "'clikit' has been removed from nixpkgs because it is not longer maintained upstream"; # Added 2026-08-08
   ColanderAlchemy = throw "'ColanderAlchemy' has been renamed to/replaced by 'colanderalchemy'"; # Converted to throw 2025-10-29
   command_runner = throw "'command_runner' has been renamed to/replaced by 'command-runner'"; # Converted to throw 2025-10-29
   commitizen = throw "commitizen has been promoted to a top-level attribute name: `pkgs.commitizen`"; # added 2025-09-14
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 16e02c0f3c1c..1e817ec9f66f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3226,8 +3226,6 @@ self: super: with self; {
 
   cligj = callPackage ../development/python-modules/cligj { };
 
-  clikit = callPackage ../development/python-modules/clikit { };
-
   clingo = toPythonModule (
     pkgs.clingo.override {
       inherit python;
