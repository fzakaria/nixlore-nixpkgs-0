From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readline70: fix build with gcc15
Date: Fri, 02 Jan 2026 12:47:14 +0000
Message-ID: <476229.patch.0e1c38e1f669@nixpkgs.nixlore.dev>
In-Reply-To: <476229@nixpkgs.nixlore.dev>
References: <476229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476229/commits/0e1c38e1f669e85853dfad04c4092cf0f6f8c7d0
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/readline/7.0.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/readline/7.0.nix b/pkgs/development/libraries/readline/7.0.nix
index e0286b952519..7a04c26ae76e 100644
--- a/pkgs/development/libraries/readline/7.0.nix
+++ b/pkgs/development/libraries/readline/7.0.nix
@@ -45,6 +45,8 @@ stdenv.mkDerivation rec {
   ]
   ++ upstreamPatches;
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-std=gnu17";
+
   meta = {
     description = "Library for interactive line editing";
 
