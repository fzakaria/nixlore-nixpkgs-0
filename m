From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.renault-api: 0.5.13 -> 0.5.14
Date: Sat, 10 Oct 2026 11:16:33 +0000
Message-ID: <572455.patch.6998d5e01aa3@nixpkgs.nixlore.dev>
In-Reply-To: <572455@nixpkgs.nixlore.dev>
References: <572455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572455/commits/6998d5e01aa324a61370005f7849c244f21fb4bd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hacf-fr/renault-api/compare/v0.5.13...v0.5.14

Changelog: https://github.com/hacf-fr/renault-api/releases/tag/v0.5.14
---
 .../python-modules/renault-api/default.nix       | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/renault-api/default.nix b/pkgs/development/python-modules/renault-api/default.nix
index b3714a1e6e44..fb9c373047b1 100644
--- a/pkgs/development/python-modules/renault-api/default.nix
+++ b/pkgs/development/python-modules/renault-api/default.nix
@@ -8,28 +8,36 @@
   dateparser,
   fetchFromGitHub,
   marshmallow-dataclass,
-  poetry-core,
   pyjwt,
+  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytestCheckHook,
   syrupy_6,
   tabulate,
   typeguard,
+  uv-build,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "renault-api";
-  version = "0.5.13";
+  version = "0.5.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hacf-fr";
     repo = "renault-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+kzIPnz34uTjUQ9hksxr3RIEg0+/w+8BdoH+ruenzi0=";
+    hash = "sha256-Bnql9nnRlVZa2d5FdejfLJp2rNi0wNXUdNOmMuLnQ+0=";
   };
 
-  build-system = [ poetry-core ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.12.21,<0.13" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
   dependencies = [
     aiohttp
