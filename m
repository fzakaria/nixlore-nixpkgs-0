From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.reflex-hosting-cli: inherit from reflex.subPkgs
Date: Wed, 29 Apr 2026 16:59:08 +0000
Message-ID: <514790.patch.406b134d6aea@nixpkgs.nixlore.dev>
In-Reply-To: <514790@nixpkgs.nixlore.dev>
References: <514790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514790/commits/406b134d6aeaacedd1df98b833f96c3677a2bfa2
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../reflex-hosting-cli/default.nix            | 68 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 2 files changed, 1 insertion(+), 69 deletions(-)
 delete mode 100644 pkgs/development/python-modules/reflex-hosting-cli/default.nix

diff --git a/pkgs/development/python-modules/reflex-hosting-cli/default.nix b/pkgs/development/python-modules/reflex-hosting-cli/default.nix
deleted file mode 100644
index cd524f2b8f74..000000000000
--- a/pkgs/development/python-modules/reflex-hosting-cli/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  hatchling,
-  charset-normalizer,
-  httpx,
-  pipdeptree,
-  platformdirs,
-  pydantic,
-  python-dateutil,
-  pyyaml,
-  rich,
-  tabulate,
-  typer,
-  websockets,
-}:
-
-buildPythonPackage rec {
-  pname = "reflex-hosting-cli";
-  version = "0.1.62";
-  pyproject = true;
-
-  # source is not published https://github.com/reflex-dev/reflex/issues/3762
-  src = fetchPypi {
-    pname = "reflex_hosting_cli";
-    inherit version;
-    hash = "sha256-ejq4ciGKfr36LqGGuDRAMi5lj6kM9+onCuwbr+HrDZg=";
-  };
-
-  pythonRelaxDeps = [
-    "click"
-    "rich"
-    "pipdeptree"
-  ];
-
-  build-system = [ hatchling ];
-
-  dependencies = [
-    charset-normalizer
-    httpx
-    pipdeptree
-    platformdirs
-    pydantic
-    python-dateutil
-    pyyaml
-    rich
-    tabulate
-    typer
-    websockets
-  ];
-
-  pythonImportsCheck = [
-    "reflex_cli"
-    "reflex_cli.cli"
-    "reflex_cli.deployments"
-  ];
-
-  # no tests on pypi
-  doCheck = false;
-
-  meta = {
-    description = "Reflex Hosting CLI";
-    homepage = "https://pypi.org/project/reflex-hosting-cli/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ pbsds ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cfe5da4aa822..d4ed381ee7e9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16702,7 +16702,7 @@ self: super: with self; {
 
   reflex-chakra = callPackage ../development/python-modules/reflex-chakra { };
 
-  reflex-hosting-cli = callPackage ../development/python-modules/reflex-hosting-cli { };
+  inherit (reflex.subPkgs) reflex-hosting-cli;
 
   reflink = callPackage ../development/python-modules/reflink { };
 
