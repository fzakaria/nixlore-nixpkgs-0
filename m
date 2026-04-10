From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/22] darwin.doc_cmds: migrate to use darwin.sourceRelease
Date: Fri, 10 Apr 2026 00:12:48 +0000
Message-ID: <508474.patch.4f980622d917@nixpkgs.nixlore.dev>
In-Reply-To: <508474@nixpkgs.nixlore.dev>
References: <508474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508474/commits/4f980622d917566ddedce28bd654a7a63b618f38
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/by-name/do/doc_cmds/package.nix           | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/do/doc_cmds/package.nix b/pkgs/os-specific/darwin/by-name/do/doc_cmds/package.nix
index 493fabf82baf..d26a1a9f4b13 100644
--- a/pkgs/os-specific/darwin/by-name/do/doc_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/do/doc_cmds/package.nix
@@ -1,15 +1,23 @@
 {
   lib,
-  apple-sdk,
   mkAppleDerivation,
   pkg-config,
   shell_cmds,
+  pkgs,
   stdenvNoCC,
   zlib,
 }:
 
 let
-  xnu = apple-sdk.sourceRelease "xnu";
+  f =
+    pkgs: prev:
+    if !pkgs.stdenv.hostPlatform.isDarwin || pkgs.stdenv.name == "bootstrap-stage0-stdenv-darwin" then
+      prev.darwin.sourceRelease
+    else
+      f pkgs.stdenv.__bootPackages pkgs;
+  # TODO(reckenrode): Use `sourceRelease` after migration has been merged and all releases updated to the same version.
+  bootstrapSourceRelease = f pkgs pkgs;
+  xnu = bootstrapSourceRelease "xnu";
 
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "doc_cmds-deps-private-headers";
