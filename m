From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rshell: modernize
Date: Sat, 06 Jun 2026 20:29:53 +0000
Message-ID: <528934.patch.f8f995f56897@nixpkgs.nixlore.dev>
In-Reply-To: <528934@nixpkgs.nixlore.dev>
References: <528934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528934/commits/f8f995f568977642003fbce3a70f6646ab1acb5d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/rs/rshell/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rs/rshell/package.nix b/pkgs/by-name/rs/rshell/package.nix
index 6386de38ef9a..64b0d1122eda 100644
--- a/pkgs/by-name/rs/rshell/package.nix
+++ b/pkgs/by-name/rs/rshell/package.nix
@@ -2,27 +2,37 @@
   lib,
   python3Packages,
   fetchPypi,
+  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "rshell";
   version = "0.0.36";
-  format = "setuptools";
+  pyproject = true;
+
+  __structuredAttrs = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     hash = "sha256-SmbYNSB0eVUOWdDdPoMAPQTE7KeKTkklD4h+0t1LC/U=";
   };
 
+  build-system = [
+    python3Packages.setuptools
+  ];
+
   dependencies = with python3Packages; [
     pyserial
     pyudev
   ];
 
+  nativeCheckInputs = [ versionCheckHook ];
+
   meta = {
     homepage = "https://github.com/dhylands/rshell";
     description = "Remote Shell for MicroPython";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ c0deaddict ];
+    mainProgram = "rshell";
   };
 })
