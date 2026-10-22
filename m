From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rex: enable strictDeps
Date: Thu, 22 Oct 2026 10:09:20 +0000
Message-ID: <577269.patch.536240e45041@nixpkgs.nixlore.dev>
In-Reply-To: <577269@nixpkgs.nixlore.dev>
References: <577269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577269/commits/536240e45041c7fe7adbc31f6de14b5333a40529
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rex/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/re/rex/package.nix b/pkgs/by-name/re/rex/package.nix
index 7179869edec2..f8deebd39437 100644
--- a/pkgs/by-name/re/rex/package.nix
+++ b/pkgs/by-name/re/rex/package.nix
@@ -16,7 +16,10 @@ perlPackages.buildPerlPackage rec {
     hash = "sha256-An0wQu+UC2dZDlmJ6W8irh5nunRIlcXdPbVpwFE3Alw=";
   };
 
-  buildInputs = with perlPackages; [
+  buildInputs = [
+    rsync
+  ]
+  ++ (with perlPackages; [
     FileShareDirInstall
     ParallelForkManager
     StringEscape
@@ -26,10 +29,7 @@ perlPackages.buildPerlPackage rec {
     TestUseAllModules
     TestException
     SubOverride
-
-    rsync
-    which
-  ];
+  ]);
 
   # These are part of a greater effort to add better support upstream:
   # https://github.com/RexOps/Rex/compare/master...nixos
@@ -83,6 +83,12 @@ perlPackages.buildPerlPackage rec {
     YAML
   ];
 
+  nativeCheckInputs = [
+    which
+  ];
+
+  strictDeps = true;
+
   outputs = [ "out" ];
 
   postPatch = ''
