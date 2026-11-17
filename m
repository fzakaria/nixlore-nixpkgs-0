From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] macaulay2: add option to disable documentation generation
Date: Tue, 17 Nov 2026 22:16:21 +0000
Message-ID: <589657.patch.ef90a1d4c339@nixpkgs.nixlore.dev>
In-Reply-To: <589657@nixpkgs.nixlore.dev>
References: <589657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589657/commits/ef90a1d4c339169f935eadf40da24dce040f46d0
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macaulay2/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
index a6de27ed1208..7b31a1e2c917 100644
--- a/pkgs/by-name/ma/macaulay2/package.nix
+++ b/pkgs/by-name/ma/macaulay2/package.nix
@@ -59,8 +59,13 @@
   xz,
   llvmPackages,
 
-  downloadDocs ? true,
+  disableDocs ? false,
+  downloadDocs ? !disableDocs,
 }:
+assert disableDocs -> !downloadDocs;
+let
+  generateDocs = !(disableDocs || downloadDocs);
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "macaulay2";
   version = "1.26.06";
@@ -188,14 +193,14 @@ stdenv.mkDerivation (finalAttrs: {
         make -C libraries all-in-Macaulay2-docs
       ''
     else
-      ''
+      lib.optionalString generateDocs ''
         # ForeignFunctions documentation
         export ${lib.optionalString stdenv.hostPlatform.isDarwin "DY"}LD_LIBRARY_PATH=${lib.makeLibraryPath [ mpfr ]}
         # RInterface documentation
         export R_LIBS_SITE=${lib.makeSearchPath "library" (with rPackages; [ MASS ])}
       '';
 
-  buildFlags = lib.optionals downloadDocs [
+  buildFlags = lib.optionals (!generateDocs) [
     "MakeDocumentation=false"
   ];
 
