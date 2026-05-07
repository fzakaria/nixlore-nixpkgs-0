From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecos: fix build with GCC 15
Date: Thu, 07 May 2026 08:28:24 +0000
Message-ID: <517587.patch.c8699a03e718@nixpkgs.nixlore.dev>
In-Reply-To: <517587@nixpkgs.nixlore.dev>
References: <517587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517587/commits/c8699a03e7189e77c363648edfd9541190f9a5ab
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecos/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ec/ecos/package.nix b/pkgs/by-name/ec/ecos/package.nix
index 9c35f428677a..c6ca5208ee81 100644
--- a/pkgs/by-name/ec/ecos/package.nix
+++ b/pkgs/by-name/ec/ecos/package.nix
@@ -15,6 +15,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-WMgqDc+XAY3g2wwlefjJ0ATxR5r/jL971FZKtxsunnU=";
   };
 
+  # tests call no-arg-declared functions with args; pre-C23 allows it
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   buildPhase = ''
     runHook preBuild
 
