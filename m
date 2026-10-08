From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kicad{,-small}: 10.0.6 -> 10.0.7
Date: Thu, 08 Oct 2026 00:41:21 +0000
Message-ID: <571559.patch.884112a55449@nixpkgs.nixlore.dev>
In-Reply-To: <571559@nixpkgs.nixlore.dev>
References: <571559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571559/commits/884112a55449f27cc5674b685cf110b3e74c4bf4
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.kicad.org/blog/2026/10/KiCad-10.0.7-Release/
Diff: https://gitlab.com/kicad/code/kicad/-/compare/10.0.6...10.0.7
---
 pkgs/by-name/ki/kicad/versions.nix   | 22 +++++++++++-----------
 pkgs/by-name/ki/kicad/writable.patch | 12 ++++++------
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index db1f6ce16c9f..837d4987109e 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -3,23 +3,23 @@
 {
   "kicad" = {
     kicadVersion = {
-      version = "10.0.6";
+      version = "10.0.7";
       src = {
-        rev = "e757247bdec054f139487cc5c63ce6a5e76f7432";
-        sha256 = "0x9376x4nigqnx4d82qixz41p779svjdsgkxv6l0kmn3snvwbcgk";
+        rev = "93a8a4827b0b2a01a6d1599733e6964e6ea94cf9";
+        sha256 = "0wzv12hrk08rak65kl1la5yj80x1qspssc2a032cc8w1j1cfs0pv";
       };
     };
     libVersion = {
-      version = "10.0.6";
+      version = "10.0.7";
       libSources = {
-        symbols.rev = "a496b9e6752ef1a44e3711409f39d080d74519a0";
-        symbols.sha256 = "0ynmi6qg5cac37vn0q986vh2a560ab8vb24yg7bfbkyj8b5xk353";
-        templates.rev = "46d7ee8fe0c19837672c33c3747c2fe87eaae853";
+        symbols.rev = "1b2b42d49bc41559e43f590b084e7fe8f1e7f5fc";
+        symbols.sha256 = "056m402jkzz3pl5h2k48ywcqcrivvnhwrpc1rrxblcsmk1psfsxb";
+        templates.rev = "4648afc6db95e2d4f1fef21274ccf82235cedf1f";
         templates.sha256 = "0zs29zn8qjgxv0w1vyr8yxmj02m8752zagn4vcraqgik46dwg2id";
-        footprints.rev = "e0779daea58396261bd88a84b2b126eff8b90794";
-        footprints.sha256 = "11hhdk8g7hsm50817x7204lzm1qpjpfjr82gyrnhdshnnzd0hbf7";
-        packages3d.rev = "125f0268659a530ec6b78fec645f86228f09aae7";
-        packages3d.sha256 = "1mkcf6yn64pqjk51srnv5cidcji0hrx8nfh0q5zyc4ca7p7984li";
+        footprints.rev = "25a0b01dd7d0f130582e535f368f64a90ecd3f1a";
+        footprints.sha256 = "06qc8nkgfd5301bzqqiqwg44g6pgjn0i9gp8j4585ay1vfd19ab4";
+        packages3d.rev = "dd37eac8d2f52389c61120439c04a6617f11aff5";
+        packages3d.sha256 = "1q9jdrqcbxypy5zw50ganhkri71pq796ghxx3b10pin0300d1lwl";
       };
     };
   };
diff --git a/pkgs/by-name/ki/kicad/writable.patch b/pkgs/by-name/ki/kicad/writable.patch
index a2969f26f43b..6c74dd509bad 100644
--- a/pkgs/by-name/ki/kicad/writable.patch
+++ b/pkgs/by-name/ki/kicad/writable.patch
@@ -25,10 +25,10 @@ diff --git a/kicad/project_template.cpp b/kicad/project_template.cpp
 index bf951fcddb..2bef94326b 100644
 --- a/kicad/project_template.cpp
 +++ b/kicad/project_template.cpp
-@@ -282,6 +282,21 @@ bool PROJECT_TEMPLATE::CreateProject( wxFileName& aNewProjectPath, wxString* aEr
+@@ -371,6 +371,21 @@ bool PROJECT_TEMPLATE::CreateProject( wxFileName& aNewProjectPath, wxString* aEr
  
-             result = false;
-         }
+                 result = false;
+             }
 +	else if( !destFile.IsFileWritable() && !destFile.SetPermissions(0644) )
 +        {
 +            if( aErrorMsg )
@@ -44,6 +44,6 @@ index bf951fcddb..2bef94326b 100644
 +
 +            result = false;
 +	}
-     }
- 
-     return result;
+             else
+             {
+                 KIPLATFORM::IO::MakeWriteable( destFile.GetFullPath() );
