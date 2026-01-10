From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mosml: fix build with gcc 15
Date: Sat, 10 Jan 2026 11:42:22 +0000
Message-ID: <478709.patch.ce84282e0ba2@nixpkgs.nixlore.dev>
In-Reply-To: <478709@nixpkgs.nixlore.dev>
References: <478709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478709/commits/ce84282e0ba223a03834088974153f8511f181a5
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mosml/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/mosml/package.nix b/pkgs/by-name/mo/mosml/package.nix
index 8ae2488cef00..dd9e8290a147 100644
--- a/pkgs/by-name/mo/mosml/package.nix
+++ b/pkgs/by-name/mo/mosml/package.nix
@@ -20,7 +20,8 @@ stdenv.mkDerivation rec {
     "CC=${stdenv.cc.targetPrefix}cc"
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-fpermissive";
+  # Version 2.10.1 (dated August 2014) breaks with newer compilers
+  env.NIX_CFLAGS_COMPILE = "-fpermissive -std=gnu17";
 
   src = fetchFromGitHub {
     owner = "kfl";
