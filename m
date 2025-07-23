From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ucx: mark loongarch64 badPlatform
Date: Wed, 23 Jul 2025 22:29:29 +0000
Message-ID: <427890.patch.41d9acc3f742@nixpkgs.nixlore.dev>
In-Reply-To: <427890@nixpkgs.nixlore.dev>
References: <427890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427890/commits/41d9acc3f74264c50d4ba68b3309dbeff4699152
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/ucx/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/uc/ucx/package.nix b/pkgs/by-name/uc/ucx/package.nix
index b020231c25ce..c82c686ac243 100644
--- a/pkgs/by-name/uc/ucx/package.nix
+++ b/pkgs/by-name/uc/ucx/package.nix
@@ -108,6 +108,9 @@ stdenv'.mkDerivation (finalAttrs: {
     homepage = "https://www.openucx.org";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.linux;
+    # LoongArch64 is not supported.
+    # See: https://github.com/openucx/ucx/issues/9873
+    badPlatforms = lib.platforms.loongarch64;
     maintainers = with lib.maintainers; [ markuskowa ];
   };
 })
