From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] openrct2: fix data path flags in wrapper
Date: Thu, 05 Nov 2026 19:45:15 +0000
Message-ID: <583759.patch.127f524f4790@nixpkgs.nixlore.dev>
In-Reply-To: <583759@nixpkgs.nixlore.dev>
References: <583759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583759/commits/127f524f479065249d79cbc517527eeaf516ab34
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrct2/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index 88b32b94df05..29a5fb3bd28c 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -84,7 +84,6 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
     unzip
-    makeWrapper
     makeBinaryWrapper
     versionCheckHook
   ];
@@ -207,8 +206,14 @@ stdenv.mkDerivation (finalAttrs: {
     else
       ''
         wrapProgram $out/bin/openrct2 \
-          ${lib.optionalString (rct1Path != null) "--add-flags '--rct1-data-path=\"${rct1Path}\"'"} \
-          ${lib.optionalString (rct2Path != null) "--add-flags '--rct2-data-path=\"${rct2Path}\"'"}
+          ${
+            lib.optionalString (
+              rct1Path != null
+            ) "--add-flag ${lib.escapeShellArg "--rct1-data-path=${rct1Path}"}"
+          } \
+          ${lib.optionalString (
+            rct2Path != null
+          ) "--add-flag ${lib.escapeShellArg "--rct2-data-path=${rct2Path}"}"}
       '';
 
   passthru.updateScript = ./update.sh;
