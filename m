From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: revert conditional updateScript declaration
Date: Sat, 17 Oct 2026 16:03:31 +0000
Message-ID: <575312.patch.e11bf3a3efbe@nixpkgs.nixlore.dev>
In-Reply-To: <575312@nixpkgs.nixlore.dev>
References: <575312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575312/commits/e11bf3a3efbe5d3d188bc9d06a370632a70d50db
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit goal was to stop the bump bot to post PRs for each flavor.
The bot is too smart though, and it will still try to bump a package
without an explicit updateScript. This is why we needed:
36ed9364b05365f27a103ba4c5fd1bf181c6e267
---
 pkgs/by-name/ll/llama-cpp/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 4478e61e2a11..e0f0171056c7 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -240,9 +240,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     "test-state-restore-fragmented"
   ];
 
-  passthru = lib.optionalAttrs (!cudaSupport && !rocmSupport && !vulkanSupport) {
-    updateScript = ./update.sh;
-  };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     description =
