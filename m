From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.powerfox: 1.3.0 -> 2.0.0
Date: Mon, 15 Dec 2025 10:18:24 +0000
Message-ID: <470985.patch.5c7680439293@nixpkgs.nixlore.dev>
In-Reply-To: <470985@nixpkgs.nixlore.dev>
References: <470985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470985/commits/5c7680439293cc7a7b2a867e5a9f31d01181512e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/klaasnicolaas/python-powerfox/releases/tag/v2.0.0
---
 .../python-modules/powerfox/default.nix        | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/powerfox/default.nix b/pkgs/development/python-modules/powerfox/default.nix
index 79bcfce0e371..c2e0acb4becc 100644
--- a/pkgs/development/python-modules/powerfox/default.nix
+++ b/pkgs/development/python-modules/powerfox/default.nix
@@ -4,42 +4,28 @@
   aresponses,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   mashumaro,
   orjson,
   poetry-core,
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
-  pythonOlder,
   syrupy,
   yarl,
 }:
 
 buildPythonPackage rec {
   pname = "powerfox";
-  version = "1.3.0";
+  version = "2.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
-
   src = fetchFromGitHub {
     owner = "klaasnicolaas";
     repo = "python-powerfox";
     tag = "v${version}";
-    hash = "sha256-oGOKh+/KCR7eFi4b8TrLiBiOfauhUhKkRvPMejwelJY=";
+    hash = "sha256-ygzO4/KZ9XUBjLVq48gvyZVEVRB1VJV6DpuHGKNXP54=";
   };
 
-  patches = [
-    # requires poetry-core>=2.0
-    (fetchpatch2 {
-      url = "https://github.com/klaasnicolaas/python-powerfox/commit/e3f1e39573fc278cd2800a2d4f4315cf0aff592b.patch";
-      includes = [ "pyproject.toml" ];
-      hash = "sha256-hkXLT3IWBVlbAwWvu/erENEsxOuIb8wv9UIVtAZqMPc=";
-      revert = true;
-    })
-  ];
-
   build-system = [ poetry-core ];
 
   dependencies = [
