From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python313Packages.spdx-tools: migrate to finalAttrs
Date: Mon, 26 Jan 2026 11:58:25 +0000
Message-ID: <483963.patch.f6719a7001dd@nixpkgs.nixlore.dev>
In-Reply-To: <483963@nixpkgs.nixlore.dev>
References: <483963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483963/commits/f6719a7001dde1686e50d09c65a5f6d402d2e4c4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spdx-tools/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/spdx-tools/default.nix b/pkgs/development/python-modules/spdx-tools/default.nix
index d153461f16d1..b3dfe906c11f 100644
--- a/pkgs/development/python-modules/spdx-tools/default.nix
+++ b/pkgs/development/python-modules/spdx-tools/default.nix
@@ -16,7 +16,7 @@
   xmltodict,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "spdx-tools";
   version = "0.8.4";
   pyproject = true;
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "spdx";
     repo = "tools-python";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-loD+YXRCEYRynOKf7Da43SA7JQVYP1IzJe2f7ssJTtI=";
   };
 
@@ -63,8 +63,8 @@ buildPythonPackage rec {
   meta = {
     description = "SPDX parser and tools";
     homepage = "https://github.com/spdx/tools-python";
-    changelog = "https://github.com/spdx/tools-python/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/spdx/tools-python/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
