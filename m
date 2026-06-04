From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages: uefi-firmware-parser: 1.13 -> 1.16, updateScript, and maintainer
Date: Thu, 04 Jun 2026 03:14:16 +0000
Message-ID: <527830.patch.2854ca9ce029@nixpkgs.nixlore.dev>
In-Reply-To: <527830@nixpkgs.nixlore.dev>
References: <527830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527830/commits/2854ca9ce029fd7d3a7113ea740e2a78f9746ff2
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uprev uefi-firmware-parser to 1.16, add automatic updateScript, and
myself as maintainer.
---
 .../python-modules/uefi-firmware-parser/default.nix      | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/uefi-firmware-parser/default.nix b/pkgs/development/python-modules/uefi-firmware-parser/default.nix
index ed7946baf952..031880430d35 100644
--- a/pkgs/development/python-modules/uefi-firmware-parser/default.nix
+++ b/pkgs/development/python-modules/uefi-firmware-parser/default.nix
@@ -2,20 +2,21 @@
   fetchFromGitHub,
   lib,
   buildPythonPackage,
+  nix-update-script,
   setuptools,
   wheel,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "uefi-firmware-parser";
-  version = "1.13";
+  version = "1.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "theopolis";
     repo = "uefi-firmware-parser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Yiw9idmvSpx4CcVrXHznR8vK/xl7DTL+L7k4Nvql2B8=";
+    hash = "sha256-2vYTOC7cOiQXPMhYM+hqmFyCJeXCkx6RSxgaTIZqbds=";
   };
 
   build-system = [
@@ -27,13 +28,15 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "uefi_firmware" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Tool for parsing, extracting, and recreating UEFI firmware volumes";
     homepage = "https://github.com/theopolis/uefi-firmware-parser";
     changelog = "https://github.com/theopolis/uefi-firmware-parser/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.mit;
     mainProgram = "uefi-firmware-parser";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.elliotberman ];
     platforms = lib.platforms.unix;
   };
 })
