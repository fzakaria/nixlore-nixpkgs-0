From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] python3Packages: uefi-firmware-parser: 1.13 -> 1.16, updateScript, and maintainer
Date: Wed, 17 Jun 2026 02:20:04 +0000
Message-ID: <532521.patch.8cfc80fe4966@nixpkgs.nixlore.dev>
In-Reply-To: <532521@nixpkgs.nixlore.dev>
References: <532521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532521/commits/8cfc80fe49663fc03e2927f44d938edf41ad6a93
X-GitHub-Login: lebensterben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uprev uefi-firmware-parser to 1.16, add automatic updateScript, and
myself as maintainer.

(cherry picked from commit 2854ca9ce029fd7d3a7113ea740e2a78f9746ff2)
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
