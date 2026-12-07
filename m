From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] eduke32: simplify src fetching with postCheckout
Date: Mon, 07 Dec 2026 02:03:15 +0000
Message-ID: <598553.patch.f69ac3641425@nixpkgs.nixlore.dev>
In-Reply-To: <598553@nixpkgs.nixlore.dev>
References: <598553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598553/commits/f69ac3641425ab62bfcb26a5080697f9ee281e05
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eduke32/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ed/eduke32/package.nix b/pkgs/by-name/ed/eduke32/package.nix
index 64fd056fff3d..db2416e03858 100644
--- a/pkgs/by-name/ed/eduke32/package.nix
+++ b/pkgs/by-name/ed/eduke32/package.nix
@@ -36,11 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
     rev = "0baaeaab4d4169e6842a45002298b4458aff49a0";
     hash = "sha256-oy/kGIXkVw6II/RMy+P79dw75iAevCggaTojgqQp36o=";
     deepClone = true;
-    leaveDotGit = true;
-    postFetch = ''
-      cd $out
-      git rev-list --count HEAD > VC_REV
-      rm -rf .git
+    leaveDotGit = false;
+    postCheckout = ''
+      git -C "$out" rev-list --count HEAD > "$out/VC_REV"
     '';
   };
 
