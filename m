From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] i3altlayout: migrate to pyproject
Date: Sun, 14 Jun 2026 20:06:44 +0000
Message-ID: <531773.patch.03c1be3cacf9@nixpkgs.nixlore.dev>
In-Reply-To: <531773@nixpkgs.nixlore.dev>
References: <531773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531773/commits/03c1be3cacf9f45ec35a3828310894257662a163
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3altlayout/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/i3/i3altlayout/package.nix b/pkgs/by-name/i3/i3altlayout/package.nix
index 7904c5dcab61..ef080a0da547 100644
--- a/pkgs/by-name/i3/i3altlayout/package.nix
+++ b/pkgs/by-name/i3/i3altlayout/package.nix
@@ -7,7 +7,7 @@
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "i3altlayout";
   version = "0.3";
-  format = "setuptools";
+  pyproject = true;
 
   __structuredAttrs = true;
 
@@ -16,6 +16,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-DhOYeSCxKthr2fEMGMBXjUYeCJjj6AV4d05So4eDF8A=";
   };
 
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
   pythonRemoveDeps = [ "enum-compat" ];
 
   pythonPath = with python3Packages; [
