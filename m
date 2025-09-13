From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.scancode-toolkit: pre-generate index file
Date: Sat, 13 Sep 2025 17:07:08 +0000
Message-ID: <442675.patch.9b60b1315148@nixpkgs.nixlore.dev>
In-Reply-To: <442675@nixpkgs.nixlore.dev>
References: <442675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442675/commits/9b60b131514809822a64279e7f0abd6b7a93e27f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is needed to run the scancode cli to scan a codebase otherwise it complains about a non-writable file.
---
 pkgs/development/python-modules/scancode-toolkit/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/scancode-toolkit/default.nix b/pkgs/development/python-modules/scancode-toolkit/default.nix
index 089c4af137e1..26280e0a3d70 100644
--- a/pkgs/development/python-modules/scancode-toolkit/default.nix
+++ b/pkgs/development/python-modules/scancode-toolkit/default.nix
@@ -137,7 +137,9 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  # Pre-genrating license index
   postInstall = ''
+    $out/bin/scancode-reindex-licenses
   '';
 
   pythonImportsCheck = [ "scancode" ];
