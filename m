From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llama-cpp: do not overwrite the actual llama cli
Date: Mon, 13 Jul 2026 13:41:54 +0000
Message-ID: <541453.patch.e5c00aeb8ad0@nixpkgs.nixlore.dev>
In-Reply-To: <541453@nixpkgs.nixlore.dev>
References: <541453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541453/commits/e5c00aeb8ad0fe18df201524eb44ab2ca91b42fa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 92b2793f8b3aafe0f2f157095828ba33c668b07f)
---
 pkgs/by-name/ll/llama-cpp/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 9c3dcf2fada7..f74dea755ba7 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -176,9 +176,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   # upstream plans on adding targets at the cmakelevel, remove those
   # additional steps after that
   postInstall = ''
-    # Match previous binary name for this package
-    ln -sf $out/bin/llama-cli $out/bin/llama
-
     mkdir -p $out/include
     cp $src/include/llama.h $out/include/
 
