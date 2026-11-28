From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ttn-client: 1.3.1 -> 1.3.2
Date: Sat, 28 Nov 2026 08:23:21 +0000
Message-ID: <594490.patch.3ab218fd3024@nixpkgs.nixlore.dev>
In-Reply-To: <594490@nixpkgs.nixlore.dev>
References: <594490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594490/commits/3ab218fd3024bca8dc432d87c418536962367b3a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/angelnu/thethingsnetwork_python_client/releases/tag/v1.3.2
---
 .../python-modules/ttn-client/default.nix     | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/ttn-client/default.nix b/pkgs/development/python-modules/ttn-client/default.nix
index c37a301b9050..1aa68f607e33 100644
--- a/pkgs/development/python-modules/ttn-client/default.nix
+++ b/pkgs/development/python-modules/ttn-client/default.nix
@@ -3,25 +3,29 @@
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
+  hatch-vcs,
   hatchling,
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ttn-client";
-  version = "1.3.1";
+  version = "1.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "angelnu";
     repo = "thethingsnetwork_python_client";
-    tag = "v${version}";
-    hash = "sha256-Fh2l3SL72D0yXwOil73VFQjCLli3GZwsatNIYVmOoTA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xxgtgrnyNwNaADQ1iEhBEUc4w1a59m2ec8EFhS6QMZQ=";
   };
 
-  build-system = [ hatchling ];
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
@@ -40,10 +44,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    description = "Module to fetch/receive and parse uplink messages from The Thinks Network";
+    description = "Module to fetch/receive and parse uplink messages from The Things Network";
     homepage = "https://github.com/angelnu/thethingsnetwork_python_client";
-    changelog = "https://github.com/angelnu/thethingsnetwork_python_client/releases/tag/${src.tag}";
+    changelog = "https://github.com/angelnu/thethingsnetwork_python_client/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
