From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] dotnet/update.nix: limit updates to same feature band
Date: Sat, 14 Mar 2026 16:35:44 +0000
Message-ID: <499865.patch.1ee93fe14c29@nixpkgs.nixlore.dev>
In-Reply-To: <499865@nixpkgs.nixlore.dev>
References: <499865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499865/commits/1ee93fe14c29a7f8e727586302cb556a9fcb7245
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/update.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/update.nix b/pkgs/development/compilers/dotnet/update.nix
index 78b3bb31956b..aa37f6ea8ee4 100644
--- a/pkgs/development/compilers/dotnet/update.nix
+++ b/pkgs/development/compilers/dotnet/update.nix
@@ -18,7 +18,16 @@
 }:
 
 let
-  inherit (lib.importJSON releaseManifestFile) channel tag;
+  inherit (lib.importJSON releaseManifestFile) channel tag sdkVersion;
+
+  # version including up to the sdk feature band
+  sdkVersionPrefix =
+    let
+      parts = lib.take 3 (lib.splitVersion sdkVersion);
+      patch = lib.elemAt parts 2;
+      band = lib.substring 0 (lib.stringLength patch - 2) patch;
+    in
+    lib.concatStringsSep "." (lib.replaceElemAt parts 2 band);
 
   pkg = stdenvNoCC.mkDerivation {
     name = "update-dotnet-vmr-env";
@@ -69,7 +78,7 @@ writeScript "update-dotnet-vmr.sh" ''
               select(
                   ${lib.optionalString (!allowPrerelease) ".prerelease == false and"}
                   .draft == false and
-                  (.tag_name | startswith("v${channel}")))) |
+                  (.tag_name | startswith("v${sdkVersionPrefix}")))) |
           first
   EOF
       )
