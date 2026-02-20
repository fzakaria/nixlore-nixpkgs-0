From: "sauricat" <saurica@kazv.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnu-smalltalk: fix uncompilable error
Date: Fri, 20 Feb 2026 11:06:17 +0000
Message-ID: <492434.patch.53f890e21852@nixpkgs.nixlore.dev>
In-Reply-To: <492434@nixpkgs.nixlore.dev>
References: <492434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492434/commits/53f890e21852460a388badf95c7960d51cd5ec78
X-GitHub-Login: sauricat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnu-smalltalk/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gn/gnu-smalltalk/package.nix b/pkgs/by-name/gn/gnu-smalltalk/package.nix
index 43b33c1b4dbc..069c0a4b1682 100644
--- a/pkgs/by-name/gn/gnu-smalltalk/package.nix
+++ b/pkgs/by-name/gn/gnu-smalltalk/package.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   enableParallelBuilding = true;
+  env.NIX_CFLAGS_COMPILE = "-std=gnu99";
 
   # The dependencies and their justification are explained at
   # http://smalltalk.gnu.org/download
