From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdk-ciel: add checks
Date: Tue, 01 Dec 2026 13:17:51 +0000
Message-ID: <596102.patch.2368a2b71db0@nixpkgs.nixlore.dev>
In-Reply-To: <596102@nixpkgs.nixlore.dev>
References: <596102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596102/commits/2368a2b71db01506de137c6fe386ee9f211732a9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdk-ciel/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pd/pdk-ciel/package.nix b/pkgs/by-name/pd/pdk-ciel/package.nix
index e60c4022287f..625ac8d3e5cb 100644
--- a/pkgs/by-name/pd/pdk-ciel/package.nix
+++ b/pkgs/by-name/pd/pdk-ciel/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   python3Packages,
+  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -31,6 +32,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     zstandard
   ];
 
+  pythonImportsCheck = [ "ciel" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     description = "Tool for managing Process Design Kits (PDKs) for ASIC and FPGA flows";
     homepage = "https://github.com/fossi-foundation/ciel";
