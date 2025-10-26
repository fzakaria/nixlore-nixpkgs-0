From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gxmatcheq: fix build
Date: Sun, 26 Oct 2025 14:07:35 +0000
Message-ID: <455874.patch.18042df49653@nixpkgs.nixlore.dev>
In-Reply-To: <455874@nixpkgs.nixlore.dev>
References: <455874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455874/commits/18042df49653f6aa69d601727d16cf4e2c76cc7e
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gx/gxmatcheq-lv2/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gx/gxmatcheq-lv2/package.nix b/pkgs/by-name/gx/gxmatcheq-lv2/package.nix
index 1845be27c664..340f1b9a895c 100644
--- a/pkgs/by-name/gx/gxmatcheq-lv2/package.nix
+++ b/pkgs/by-name/gx/gxmatcheq-lv2/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  gcc13Stdenv,
   fetchFromGitHub,
   xorg,
   xorgproto,
@@ -8,7 +9,12 @@
   lv2,
   pkg-config,
 }:
-stdenv.mkDerivation (finalAttrs: {
+let
+  # see: https://github.com/brummer10/GxMatchEQ.lv2/issues/8
+  # Use gcc13 on Linux, but default stdenv (clang) elsewhere
+  buildStdenv = if stdenv.hostPlatform.isLinux then gcc13Stdenv else stdenv;
+in
+buildStdenv.mkDerivation (finalAttrs: {
   pname = "GxMatchEQ.lv2";
   version = "0.1";
 
