From: "mana-byte" <manaikilaut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadcn: 2.0.3 -> 3.7.0
Date: Fri, 30 Jan 2026 16:00:56 +0000
Message-ID: <485385.patch.0db4ceb12cf5@nixpkgs.nixlore.dev>
In-Reply-To: <485385@nixpkgs.nixlore.dev>
References: <485385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485385/commits/0db4ceb12cf5e97ed0a78afd0300268ae2e2df67
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadcn/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sh/shadcn/package.nix b/pkgs/by-name/sh/shadcn/package.nix
index 915dc71f8e0b..dd8f3cda6e82 100644
--- a/pkgs/by-name/sh/shadcn/package.nix
+++ b/pkgs/by-name/sh/shadcn/package.nix
@@ -12,13 +12,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "shadcn";
-  version = "2.0.3";
+  version = "3.7.0";
 
   src = fetchFromGitHub {
     owner = "shadcn-ui";
     repo = "ui";
     rev = "shadcn@${finalAttrs.version}";
-    hash = "sha256-OBLKCj+v5KgYslJGuwLgJHjgcrxLPiiyO5/ucrJ14Ws=";
+    hash = "sha256-9dlSAEkl6NgZGT2noVEfstt8TbIy0Fz+/s5L+MWpblg=";
   };
 
   pnpmWorkspaces = [ "shadcn" ];
@@ -30,8 +30,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       pnpmWorkspaces
       ;
     pnpm = pnpm_9;
-    fetcherVersion = 1;
-    hash = "sha256-/80LJm65ZRqyfhsNqGl83bsI2wjgVkvrA6Ij4v8rtoQ=";
+    fetcherVersion = 2;
+    hash = "sha256-clTcaTar7m2jEX9cMPtSPeBtt17LaMzlwlLXhPKc+kk=";
   };
 
   nativeBuildInputs = [
@@ -56,7 +56,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     cp -r {packages,node_modules} $out/lib
 
     # cleanup
-    rm -r $out/lib/packages/{cli,shadcn/src}
     find $out/lib/packages/shadcn -name '*.ts' -delete
 
     makeWrapper ${lib.getExe nodejs} $out/bin/shadcn \
