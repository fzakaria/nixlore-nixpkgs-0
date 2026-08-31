From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] outline: shrink output closure size
Date: Mon, 31 Aug 2026 20:15:21 +0000
Message-ID: <558528.patch.d791316af5b6@nixpkgs.nixlore.dev>
In-Reply-To: <558528@nixpkgs.nixlore.dev>
References: <558528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558528/commits/d791316af5b67c8e5ffdcdb090c7cf037207e7f7
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shrinks the closure from 1.2GB to 627MB. Removes various unneeded files
and runs yarn workspaces focus to go to only production dependencies
instead of shipping devDependencies that are unneeded.
---
 pkgs/by-name/ou/outline/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ou/outline/package.nix b/pkgs/by-name/ou/outline/package.nix
index be0800e50df1..add6d2fc50a2 100644
--- a/pkgs/by-name/ou/outline/package.nix
+++ b/pkgs/by-name/ou/outline/package.nix
@@ -49,8 +49,12 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
+    yarn workspaces focus --production
+
     mkdir -p $out/bin $out/share/outline
     mv build server public node_modules $out/share/outline/
+    find $out/share/outline/node_modules -name "*.map" -delete
+    find $out/share/outline/node_modules -name "*.d.ts" -delete
 
     node_modules=$out/share/outline/node_modules
     build=$out/share/outline/build
