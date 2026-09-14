From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.minari: 0.5.3 -> 0.5.4
Date: Mon, 14 Sep 2026 08:04:35 +0000
Message-ID: <563128.patch.2058f9efcc30@nixpkgs.nixlore.dev>
In-Reply-To: <563128@nixpkgs.nixlore.dev>
References: <563128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563128/commits/2058f9efcc300ce4abb738b1e22bcd72428f027a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Farama-Foundation/Minari/compare/v0.5.3...v0.5.4

Changelog: https://github.com/Farama-Foundation/Minari/releases/tag/v0.5.4
---
 .../development/python-modules/minari/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/minari/default.nix b/pkgs/development/python-modules/minari/default.nix
index e71d3f557ec5..fe8357ec1e3a 100644
--- a/pkgs/development/python-modules/minari/default.nix
+++ b/pkgs/development/python-modules/minari/default.nix
@@ -29,16 +29,17 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "minari";
-  version = "0.5.3";
+  version = "0.5.4";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Farama-Foundation";
     repo = "Minari";
-    tag = "v${version}";
-    hash = "sha256-LvJwp2dZdGPazJPWQtrk+v7zaPjOlomBu5j9avVdCcA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bLOlhc87Ew1tq9bQA9nfTLznXuOogZoE4mcjJeMQbU0=";
   };
 
   build-system = [
@@ -80,7 +81,7 @@ buildPythonPackage rec {
     jaxlib
     pytestCheckHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   disabledTests = [
     # Require internet access
@@ -101,7 +102,7 @@ buildPythonPackage rec {
   meta = {
     description = "Standard format for offline reinforcement learning datasets, with popular reference datasets and related utilities";
     homepage = "https://github.com/Farama-Foundation/Minari";
-    changelog = "https://github.com/Farama-Foundation/Minari/releases/tag/v${version}";
+    changelog = "https://github.com/Farama-Foundation/Minari/releases/tag/${finalAttrs.src.tag}";
     license = with lib.licenses; [
       asl20
       mit
@@ -109,4 +110,4 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "minari";
   };
-}
+})
