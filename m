From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] ultimate-doom-builder: simplify src fetching with postCheckout
Date: Mon, 07 Dec 2026 02:00:12 +0000
Message-ID: <598551.patch.559c59d987d7@nixpkgs.nixlore.dev>
In-Reply-To: <598551@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551/commits/559c59d987d7b5fe7282a30b385f47fb23c9e67d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ultimate-doom-builder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ul/ultimate-doom-builder/package.nix b/pkgs/by-name/ul/ultimate-doom-builder/package.nix
index e90574b75d89..2b452a0df57b 100644
--- a/pkgs/by-name/ul/ultimate-doom-builder/package.nix
+++ b/pkgs/by-name/ul/ultimate-doom-builder/package.nix
@@ -27,10 +27,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-6L8dND/QGK4j5rllO7RyErPDb4x04vAbIZC1BYJME9c=";
     # The build embeds the commit count and short hash, which upstream reads from git
     deepClone = true;
-    postFetch = ''
+    leaveDotGit = false;
+    postCheckout = ''
       git -C "$out" rev-list --count HEAD > "$out/COMMIT_COUNT"
       git -C "$out" rev-parse --short=7 HEAD > "$out/COMMIT_HASH"
-      rm -rf "$out/.git"
     '';
   };
 
