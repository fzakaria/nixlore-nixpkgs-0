From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccache: Add meta.mainProgram to links
Date: Tue, 26 Aug 2025 11:11:36 +0000
Message-ID: <437083.patch.c9f8d474ffff@nixpkgs.nixlore.dev>
In-Reply-To: <437083@nixpkgs.nixlore.dev>
References: <437083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437083/commits/c9f8d474ffff970dfd5c391f1fcd471479c048b2
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inherit meta.mainProgram from unwrappedCC, which should have
meta.mainProgram set.

Fixes #437074
---
 pkgs/by-name/cc/ccache/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cc/ccache/package.nix b/pkgs/by-name/cc/ccache/package.nix
index 58957dbddec4..d38e8e92463b 100644
--- a/pkgs/by-name/cc/ccache/package.nix
+++ b/pkgs/by-name/cc/ccache/package.nix
@@ -158,6 +158,10 @@ stdenv.mkDerivation (finalAttrs: {
               ln -s ${unwrappedCC}/$file $out/$file
             done
           '';
+
+        meta = {
+          inherit (unwrappedCC.meta) mainProgram;
+        };
       };
 
     updateScript = nix-update-script { };
