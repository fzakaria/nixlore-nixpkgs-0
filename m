From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] budgie-desktop-with-plugins: Fix nested buildInputs
Date: Sun, 02 Aug 2026 07:51:51 +0000
Message-ID: <548350.patch.278f26f289e0@nixpkgs.nixlore.dev>
In-Reply-To: <548350@nixpkgs.nixlore.dev>
References: <548350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548350/commits/278f26f289e0b0f2e4ca50b0919cfc384aa4a9fc
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes this warning:
Dependency of package 'budgie-desktop-with-plugins' uses a nested
list in attribute 'buildInputs'. This is deprecated as of Nixpkgs
release 26.05, and support will be removed in a future nixpkgs release.
---
 pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix b/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix
index 3c0b3d6eb7ec..607a19eaa1f5 100644
--- a/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix
+++ b/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
     wrapGAppsHook3
   ];
 
-  buildInputs = lib.forEach plugins (plugin: plugin.buildInputs) ++ plugins;
+  buildInputs = lib.concatMap (plugin: plugin.buildInputs or [ ]) plugins ++ plugins;
 
   dontUnpack = true;
   dontConfigure = true;
