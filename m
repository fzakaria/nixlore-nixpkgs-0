From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] offpunk: 2.8 -> 3.0
Date: Tue, 10 Feb 2026 10:20:23 +0000
Message-ID: <489032.patch.4c949e5b203e@nixpkgs.nixlore.dev>
In-Reply-To: <489032@nixpkgs.nixlore.dev>
References: <489032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489032/commits/4c949e5b203e83cbddb83eda3156436c5a58605a
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/of/offpunk/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/of/offpunk/package.nix b/pkgs/by-name/of/offpunk/package.nix
index 807e0755e537..852cc0ce8507 100644
--- a/pkgs/by-name/of/offpunk/package.nix
+++ b/pkgs/by-name/of/offpunk/package.nix
@@ -3,6 +3,7 @@
   python3Packages,
   fetchFromSourcehut,
   file,
+  gettext,
   installShellFiles,
   less,
   offpunk,
@@ -14,19 +15,22 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "offpunk";
-  version = "2.8";
+  version = "3.0";
   pyproject = true;
 
   src = fetchFromSourcehut {
     owner = "~lioploum";
     repo = "offpunk";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-s/pEN7n/g9o8a/hYTC39PgbBLyCUwN5LIggqUSMKRS4=";
+    hash = "sha256-5SoMa93QbwbsryeHGc3pkkDA8v9eonZvuflSuDV2hmI=";
   };
 
   build-system = with python3Packages; [ hatchling ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    gettext
+    installShellFiles
+  ];
 
   dependencies = [
     file
