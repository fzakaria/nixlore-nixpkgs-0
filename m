From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] toluapp: enable strictDeps, add `colinsane` to maintainers
Date: Tue, 07 Oct 2025 03:49:37 +0000
Message-ID: <449345.patch.70de135c03c6@nixpkgs.nixlore.dev>
In-Reply-To: <449345@nixpkgs.nixlore.dev>
References: <449345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449345/commits/70de135c03c6bd0c5d0fe1a6fe36205977d9cf6d
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/toluapp/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/toluapp/default.nix b/pkgs/development/tools/toluapp/default.nix
index 9d3274df3a54..78eab8d64644 100644
--- a/pkgs/development/tools/toluapp/default.nix
+++ b/pkgs/development/tools/toluapp/default.nix
@@ -31,11 +31,13 @@ stdenv.mkDerivation rec {
       'cmake_minimum_required ( VERSION 4.0 )'
   '';
 
+  strictDeps = true;
+
   meta = with lib; {
     description = "Tool to integrate C/Cpp code with Lua";
     homepage = "http://www.codenix.com/~tolua/";
     license = licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ colinsane ];
     mainProgram = "tolua++";
     platforms = with platforms; unix;
   };
