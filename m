From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bashplotlib: 2021-03-31 -> 0.6.5-unstable-2021-03-31
Date: Sun, 10 Aug 2025 11:00:23 +0000
Message-ID: <432496.patch.65f8190bb4a0@nixpkgs.nixlore.dev>
In-Reply-To: <432496@nixpkgs.nixlore.dev>
References: <432496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432496/commits/65f8190bb4a0e9530de6cdb396762b79c603eb65
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bashplotlib/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/bashplotlib/package.nix b/pkgs/by-name/ba/bashplotlib/package.nix
index afac32b49113..891a04b773aa 100644
--- a/pkgs/by-name/ba/bashplotlib/package.nix
+++ b/pkgs/by-name/ba/bashplotlib/package.nix
@@ -2,11 +2,12 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication {
   pname = "bashplotlib";
-  version = "2021-03-31";
+  version = "0.6.5-unstable-2021-03-31";
   format = "pyproject";
 
   src = fetchFromGitHub {
@@ -20,13 +21,15 @@ python3Packages.buildPythonApplication {
     setuptools
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   # No tests
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/glamp/bashplotlib";
     description = "Plotting in the terminal";
-    maintainers = with maintainers; [ dtzWill ];
-    license = licenses.mit;
+    maintainers = with lib.maintainers; [ dtzWill ];
+    license = lib.licenses.mit;
   };
 }
