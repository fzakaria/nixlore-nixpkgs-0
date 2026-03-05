From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argagg: move NIX_CFLAGS_COMPILE into env for structuredAttrs
Date: Thu, 05 Mar 2026 09:40:33 +0000
Message-ID: <496830.patch.f28cd3e0a989@nixpkgs.nixlore.dev>
In-Reply-To: <496830@nixpkgs.nixlore.dev>
References: <496830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496830/commits/f28cd3e0a989890c9bdabad09e2f4660eab8b9bb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argagg/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/argagg/package.nix b/pkgs/by-name/ar/argagg/package.nix
index 7d98c02d5231..b2fb86525cb1 100644
--- a/pkgs/by-name/ar/argagg/package.nix
+++ b/pkgs/by-name/ar/argagg/package.nix
@@ -25,8 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "cmake_minimum_required( VERSION 2.8 )" "cmake_minimum_required(VERSION 3.10)"
   '';
 
-  # fixes: error: 'sprintf' is deprecated: This function is provided for compatibility reasons only.
-  NIX_CFLAGS_COMPILE = lib.optional stdenv.cc.isClang "-Wno-error=deprecated-declarations";
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    # fixes: error: 'sprintf' is deprecated: This function is provided for compatibility reasons only.
+    NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+  };
 
   meta = {
     homepage = "https://github.com/vietjtnguyen/argagg";
