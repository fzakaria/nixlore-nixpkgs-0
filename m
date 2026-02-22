From: "Nivayu" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argagg: fix build error
Date: Sun, 22 Feb 2026 11:31:07 +0000
Message-ID: <492998.patch.8bf76f37f732@nixpkgs.nixlore.dev>
In-Reply-To: <492998@nixpkgs.nixlore.dev>
References: <492998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492998/commits/8bf76f37f7324deb606b227e277e39ab18dbf551
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argagg/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ar/argagg/package.nix b/pkgs/by-name/ar/argagg/package.nix
index 96b449861fc1..7d98c02d5231 100644
--- a/pkgs/by-name/ar/argagg/package.nix
+++ b/pkgs/by-name/ar/argagg/package.nix
@@ -25,6 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "cmake_minimum_required( VERSION 2.8 )" "cmake_minimum_required(VERSION 3.10)"
   '';
 
+  # fixes: error: 'sprintf' is deprecated: This function is provided for compatibility reasons only.
+  NIX_CFLAGS_COMPILE = lib.optional stdenv.cc.isClang "-Wno-error=deprecated-declarations";
+
   meta = {
     homepage = "https://github.com/vietjtnguyen/argagg";
     description = "Argument Aggregator";
