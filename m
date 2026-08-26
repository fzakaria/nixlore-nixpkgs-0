From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matterjs-server: remove temporary build files
Date: Wed, 26 Aug 2026 01:08:10 +0000
Message-ID: <556589.patch.6bb1a443582e@nixpkgs.nixlore.dev>
In-Reply-To: <556589@nixpkgs.nixlore.dev>
References: <556589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556589/commits/6bb1a443582e43ac7110a8c6658e136d3ecf6d0b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main decrease comes from removing the dependency on nodejs-slim and the vendor npm deps derivation.

Closure size before: 1.27 GiB
after: 499.61 MiB
---
 pkgs/by-name/ma/matterjs-server/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ma/matterjs-server/package.nix b/pkgs/by-name/ma/matterjs-server/package.nix
index 5d09144d25b7..f6bcd73b35c5 100644
--- a/pkgs/by-name/ma/matterjs-server/package.nix
+++ b/pkgs/by-name/ma/matterjs-server/package.nix
@@ -36,6 +36,13 @@ buildNpmPackage (finalAttrs: {
 
   preBuild = "npm run version -- --apply";
 
+  # remove temporary build files
+  postBuild = ''
+    shopt -s globstar
+    rm node_modules/**/build/{config.gypi,Makefile,*.target.mk}
+    shopt -u globstar
+  '';
+
   dontNpmInstall = true;
 
   makeWrapperArgs = [
