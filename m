From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.aerosandbox: add missing pythonRemoveDeps
Date: Tue, 12 May 2026 18:15:55 +0000
Message-ID: <519501.patch.5aa291539ccd@nixpkgs.nixlore.dev>
In-Reply-To: <519501@nixpkgs.nixlore.dev>
References: <519501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519501/commits/5aa291539ccd670aca2ef2cebe0c868d5d6ef556
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aerosandbox/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/aerosandbox/default.nix b/pkgs/development/python-modules/aerosandbox/default.nix
index b8e0122fe1c4..7353c2e9ab91 100644
--- a/pkgs/development/python-modules/aerosandbox/default.nix
+++ b/pkgs/development/python-modules/aerosandbox/default.nix
@@ -44,6 +44,14 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "aerosandbox" ];
 
+  pythonRemoveDeps = [
+    # infinite recursion
+    "neuralfoil"
+    # not pypa-installed, so no metadata
+    # good candidate for https://github.com/NixOS/nixpkgs/pull/518530
+    "casadi"
+  ];
+
   meta = {
     description = "Aircraft design optimization made fast through modern automatic differentiation";
     homepage = "https://peterdsharpe.github.io/AeroSandbox";
