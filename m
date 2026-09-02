From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] wyrd: only depend on the odoc binary
Date: Wed, 02 Sep 2026 05:18:25 +0000
Message-ID: <559002.patch.0d3824d86590@nixpkgs.nixlore.dev>
In-Reply-To: <559002@nixpkgs.nixlore.dev>
References: <559002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559002/commits/0d3824d86590dc177919c2e328b504ce0fa0567a
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/wyrd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/wyrd/default.nix b/pkgs/tools/misc/wyrd/default.nix
index 3590f482aab9..47b47c339eb6 100644
--- a/pkgs/tools/misc/wyrd/default.nix
+++ b/pkgs/tools/misc/wyrd/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     ocamlPackages.findlib
     ocamlPackages.ocaml
-    ocamlPackages.odoc
+    (lib.getBin ocamlPackages.odoc)
   ];
 
   buildInputs = [
