From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zsh: make AGPL dependency configurable
Date: Tue, 30 Sep 2025 06:59:09 +0000
Message-ID: <447395.patch.771d4862d009@nixpkgs.nixlore.dev>
In-Reply-To: <447395@nixpkgs.nixlore.dev>
References: <447395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447395/commits/771d4862d009e3105117ecbbdfbc920ed1830178
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zs/zsh/package.nix b/pkgs/by-name/zs/zsh/package.nix
index 29ed6e6c78f5..807ac6d176b2 100644
--- a/pkgs/by-name/zs/zsh/package.nix
+++ b/pkgs/by-name/zs/zsh/package.nix
@@ -4,7 +4,6 @@
   fetchurl,
   fetchpatch,
   autoreconfHook,
-  yodl,
   perl,
   groff,
   util-linux,
@@ -14,6 +13,9 @@
   pkg-config,
   buildPackages,
   nixosTests,
+
+  enableYodl ? true,
+  yodl,
 }:
 
 let
@@ -87,6 +89,8 @@ stdenv.mkDerivation {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     util-linux
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && enableYodl) [
     yodl
   ];
 
