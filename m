From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig.fetchDeps: allows empty hash
Date: Mon, 24 Aug 2026 03:01:17 +0000
Message-ID: <555927.patch.e2dc432e1015@nixpkgs.nixlore.dev>
In-Reply-To: <555927@nixpkgs.nixlore.dev>
References: <555927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555927/commits/e2dc432e1015ba149fffe047cd133485787bd2ed
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/fetcher.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/zig/fetcher.nix b/pkgs/development/compilers/zig/fetcher.nix
index 6327fef1ed3c..9624d5a8b13a 100644
--- a/pkgs/development/compilers/zig/fetcher.nix
+++ b/pkgs/development/compilers/zig/fetcher.nix
@@ -17,7 +17,7 @@ runCommand "${name}-zig-deps"
 
     nativeBuildInputs = [ zig ];
 
-    outputHashAlgo = null;
+    outputHashAlgo = if hash == "" then "sha256" else null;
     outputHashMode = "recursive";
     outputHash = hash;
   }
