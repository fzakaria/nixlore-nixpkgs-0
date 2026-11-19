From: "Gerardo Doro" <gerrydoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] opengym: pass src and version to mcp package
Date: Thu, 19 Nov 2026 23:37:56 +0000
Message-ID: <590663.patch.8340d94df9c4@nixpkgs.nixlore.dev>
In-Reply-To: <590663@nixpkgs.nixlore.dev>
References: <590663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590663/commits/8340d94df9c41eb9c4751392d6cfcf3f5a4be205
X-GitHub-Login: gerrydoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix missing arguments when calling mcp package from passthru.

Co-Authored-By: OpenCode (Nemotron 3 Ultra) <noreply@opencode.ai>
---
 pkgs/by-name/op/opengym/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opengym/package.nix b/pkgs/by-name/op/opengym/package.nix
index 81aac7b1e6b9..4e427373e584 100644
--- a/pkgs/by-name/op/opengym/package.nix
+++ b/pkgs/by-name/op/opengym/package.nix
@@ -40,7 +40,9 @@ buildNpmPackage (finalAttrs: {
     frontend = callPackage ./frontend.nix {
       inherit (finalAttrs) src version;
     };
-    mcp = callPackage ./mcp.nix { };
+    mcp = callPackage ./mcp.nix {
+      inherit (finalAttrs) src version;
+    };
     updateScript = ./update.sh;
   };
 
