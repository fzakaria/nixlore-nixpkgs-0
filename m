From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/41] rex: enable strictDeps
Date: Mon, 26 Oct 2026 11:58:39 +0000
Message-ID: <579193.patch.61cb24952737@nixpkgs.nixlore.dev>
In-Reply-To: <579193@nixpkgs.nixlore.dev>
References: <579193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579193/commits/61cb24952737a0170c7af7eb335e504b0afcc4ac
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
