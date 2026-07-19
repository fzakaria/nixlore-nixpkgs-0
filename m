From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyclonedx-python: fix build
Date: Sun, 19 Jul 2026 21:43:17 +0000
Message-ID: <543628.patch.e85bdd372abf@nixpkgs.nixlore.dev>
In-Reply-To: <543628@nixpkgs.nixlore.dev>
References: <543628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543628/commits/e85bdd372abf6d4003c41b79ea07f94934be0a7e
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyclonedx-python/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cy/cyclonedx-python/package.nix b/pkgs/by-name/cy/cyclonedx-python/package.nix
index 431696e03d6f..8fb0e1c42da5 100644
--- a/pkgs/by-name/cy/cyclonedx-python/package.nix
+++ b/pkgs/by-name/cy/cyclonedx-python/package.nix
@@ -30,6 +30,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ]
     ++ cyclonedx-python-lib.optional-dependencies.validation;
 
+  pythonRelaxDeps = [
+    "chardet"
+  ];
+
   pythonImportsCheck = [ "cyclonedx" ];
 
   meta = {
