From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/56] stdenv: set meta.{position,license,teams,identifiers.cpeParts}
Date: Fri, 01 May 2026 21:35:36 +0000
Message-ID: <515623.patch.65b70cfe9d7d@nixpkgs.nixlore.dev>
In-Reply-To: <515623@nixpkgs.nixlore.dev>
References: <515623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515623/commits/65b70cfe9d7da28b82f46436e4fa1033aac4883b
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Tristan Ross <tristan.ross@determinate.systems>
---
 pkgs/stdenv/generic/default.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 74c64f080c2d..8d7f00032bfd 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -162,10 +162,23 @@ let
 
     // {
 
-      meta = {
-        description = "The default build environment for Unix packages in Nixpkgs";
-        platforms = lib.platforms.all;
-      };
+      meta =
+        let
+          pos = builtins.unsafeGetAttrPos "name" argsStdenv;
+        in
+        {
+          description = "The default build environment for Unix packages in Nixpkgs";
+          platforms = lib.platforms.all;
+          position = "${pos.file}:${toString pos.line}";
+          teams = [ lib.teams.stdenv ];
+          license = lib.licenses.mit;
+          identifiers.cpeParts = {
+            part = "a";
+            vendor = "nixos";
+            product = argsStdenv.name;
+            inherit version;
+          };
+        };
 
       inherit buildPlatform hostPlatform targetPlatform;
 
