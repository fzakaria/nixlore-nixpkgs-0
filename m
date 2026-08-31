From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r2modman: Clean dependencies before installation
Date: Mon, 31 Aug 2026 19:54:16 +0000
Message-ID: <558519.patch.6c0765dd988b@nixpkgs.nixlore.dev>
In-Reply-To: <558519@nixpkgs.nixlore.dev>
References: <558519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558519/commits/6c0765dd988b350e4e54b35b590bc36724f7578c
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves 550+MB of installation size. Removes all non-production
dependencies, which includes a lot of precompiled stuff we don't need.
Free size reduction!
---
 pkgs/by-name/r2/r2modman/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix
index e059d255f8a6..ff25a2b0ac8c 100644
--- a/pkgs/by-name/r2/r2modman/package.nix
+++ b/pkgs/by-name/r2/r2modman/package.nix
@@ -76,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/share/r2modman
+    yarn workspaces focus --production
     cp -r dist/electron/UnPackaged/. node_modules $out/share/r2modman
 
     (
