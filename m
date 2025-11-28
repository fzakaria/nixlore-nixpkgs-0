From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ocamlPackages.trie: small cleaning
Date: Fri, 28 Nov 2025 05:08:11 +0000
Message-ID: <465834.patch.d66b9b57a07e@nixpkgs.nixlore.dev>
In-Reply-To: <465834@nixpkgs.nixlore.dev>
References: <465834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465834/commits/d66b9b57a07e56adde7ebf9b398fbf7f1fea09c8
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/trie/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/ocaml-modules/trie/default.nix b/pkgs/development/ocaml-modules/trie/default.nix
index f0101bb73139..d0f6975b9c45 100644
--- a/pkgs/development/ocaml-modules/trie/default.nix
+++ b/pkgs/development/ocaml-modules/trie/default.nix
@@ -4,24 +4,22 @@
   fetchFromGitHub,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "trie";
   version = "1.0.0";
 
-  useDune2 = true;
-
   src = fetchFromGitHub {
     owner = "kandu";
-    repo = pname;
-    rev = version;
-    sha256 = "0s7p9swjqjsqddylmgid6cv263ggq7pmb734z4k84yfcrgb6kg4g";
+    repo = "trie";
+    tag = finalAttrs.version;
+    hash = "sha256-j7xp1svMeYIm+WScVe/B7w0jNjMtvkp9a1hLLLlO92g=";
   };
 
   meta = {
-    inherit (src.meta) homepage;
+    homepage = "https://github.com/kandu/trie/";
     license = lib.licenses.mit;
     description = "Strict impure trie tree";
     maintainers = [ lib.maintainers.vbgl ];
   };
 
-}
+})
