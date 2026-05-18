From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wcslib: fix build on darwin
Date: Mon, 18 May 2026 17:39:45 +0000
Message-ID: <521648.patch.c90287a5fc58@nixpkgs.nixlore.dev>
In-Reply-To: <521648@nixpkgs.nixlore.dev>
References: <521648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521648/commits/c90287a5fc5870b1f33f2a0259f7c95ab942c90d
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wc/wcslib/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wc/wcslib/package.nix b/pkgs/by-name/wc/wcslib/package.nix
index 83e0a53bb5cb..a56265119a1f 100644
--- a/pkgs/by-name/wc/wcslib/package.nix
+++ b/pkgs/by-name/wc/wcslib/package.nix
@@ -14,6 +14,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-eS/gXAlURDOppOpUgPrNvsLabSgFgnW16QBqHyjFZGU=";
   };
 
+  # error: call to undeclared library function 'snprintf'
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-include stdio.h";
+
   nativeBuildInputs = [ flex ];
 
   enableParallelBuilding = true;
