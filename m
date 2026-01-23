From: "Fay Ash" <56054933+yaoshiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mcp-language-server: refactor meta and fix repo reference
Date: Fri, 23 Jan 2026 05:27:58 +0000
Message-ID: <482929.patch.ea9609fef7bc@nixpkgs.nixlore.dev>
In-Reply-To: <482929@nixpkgs.nixlore.dev>
References: <482929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482929/commits/ea9609fef7bcbd338184996e232e593ae0cd0904
X-GitHub-Login: yaoshiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/by-name/mc/mcp-language-server/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-language-server/package.nix b/pkgs/by-name/mc/mcp-language-server/package.nix
index 66d3bfe98d0c..3bd9a71552ad 100644
--- a/pkgs/by-name/mc/mcp-language-server/package.nix
+++ b/pkgs/by-name/mc/mcp-language-server/package.nix
@@ -9,7 +9,7 @@ buildGoModule rec {
 
   src = fetchFromGitHub {
     owner = "isaacphi";
-    repo = pname;
+    repo = "mcp-language-server";
     rev = "v${version}";
     hash = "sha256-T0wuPSShJqVW+CcQHQuZnh3JOwqUxAKv1OCHwZMr7KM=";
   };
@@ -20,13 +20,12 @@ buildGoModule rec {
 
   vendorHash = "sha256-niDJB3QhZjz9qIGSjUEcghRpEbPUgsSuK52ncZ21DS8=";
 
-  meta = with lib; {
+  meta = {
     description = "Model Context Protocol server to interact with language servers";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     homepage = "https://github.com/isaacphi/mcp-language-server";
     mainProgram = "mcp-language-server";
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       fayash
     ];
   };
