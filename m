From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.pydocket: 0.25.2 -> 0.27.2
Date: Tue, 15 Sep 2026 07:14:55 +0000
Message-ID: <563493.patch.f88acd28d439@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493/commits/f88acd28d43938e1542d7a0c7ffa82b396ec5e66
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chrisguidry/docket/compare/0.25.2...python/v0.27.2

Changelog: https://github.com/chrisguidry/docket/releases/tag/python/v0.27.2

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../development/python-modules/pydocket/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pydocket/default.nix b/pkgs/development/python-modules/pydocket/default.nix
index 90cdc1cc21b3..0ae438f8c743 100644
--- a/pkgs/development/python-modules/pydocket/default.nix
+++ b/pkgs/development/python-modules/pydocket/default.nix
@@ -25,22 +25,29 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydocket";
-  version = "0.25.2";
+  version = "0.27.2";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "chrisguidry";
     repo = "docket";
-    tag = finalAttrs.version;
-    hash = "sha256-xiA4VHRDPv3iMil/MjFezAQCqw6rsR1nHj9fdBzHEQk=";
+    tag = "python/v${finalAttrs.version}";
+    hash = "sha256-0sj9zZqArVTUt/ohFlVcVO0moKU72AG+fsl/Q0eZ00I=";
   };
 
+  # The repository became a uv workspace, with the Python package in `python/`
+  sourceRoot = "${finalAttrs.src.name}/python";
+
   build-system = [
     hatch-vcs
     hatchling
   ];
 
+  pythonRelaxDeps = [
+    # The `>=1.45.1` floor only follows upstream's Dependabot lock bumps
+    "opentelemetry-api"
+  ];
   dependencies = [
     burner-redis
     cloudpickle
