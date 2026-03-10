From: "spotdemo4" <me@trev.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig: fetch lazy dependencies
Date: Tue, 10 Mar 2026 22:08:24 +0000
Message-ID: <498646.patch.cc7de4ef5bb5@nixpkgs.nixlore.dev>
In-Reply-To: <498646@nixpkgs.nixlore.dev>
References: <498646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498646/commits/cc7de4ef5bb59bccae033db33817fafec6ad019a
X-GitHub-Login: spotdemo4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/fetcher.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/zig/fetcher.nix b/pkgs/development/compilers/zig/fetcher.nix
index abb8acaa0838..1f61a971e688 100644
--- a/pkgs/development/compilers/zig/fetcher.nix
+++ b/pkgs/development/compilers/zig/fetcher.nix
@@ -26,7 +26,7 @@ runCommand "${name}-zig-deps"
     runHook unpackPhase
 
     cd $sourceRoot
-    zig build --fetch
+    zig build --fetch=all
 
     mv $ZIG_GLOBAL_CACHE_DIR/p $out
   ''
