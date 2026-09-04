From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] outline: shrink output closure size
Date: Fri, 04 Sep 2026 12:41:29 +0000
Message-ID: <559877.patch.138cc42193c3@nixpkgs.nixlore.dev>
In-Reply-To: <559877@nixpkgs.nixlore.dev>
References: <559877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559877/commits/138cc42193c33a28c3281d8d5e7e4bfe3bbb76b8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shrinks the closure from 1.2GB to 627MB. Removes various unneeded files
and runs yarn workspaces focus to go to only production dependencies
instead of shipping devDependencies that are unneeded.

(cherry picked from commit d791316af5b67c8e5ffdcdb090c7cf037207e7f7)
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
