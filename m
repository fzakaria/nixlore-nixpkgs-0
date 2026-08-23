From: "kiaru" <r_fritscheholmstrom@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] argotlunar: enable structured attrs
Date: Sun, 23 Aug 2026 19:35:35 +0000
Message-ID: <555833.patch.217e31132b4b@nixpkgs.nixlore.dev>
In-Reply-To: <555833@nixpkgs.nixlore.dev>
References: <555833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555833/commits/217e31132b4b1f89f76f3bc72eec632a53ddd684
X-GitHub-Login: smootswag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argotlunar/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/argotlunar/package.nix b/pkgs/by-name/ar/argotlunar/package.nix
index 099b920e0ede..40381e2c10c9 100644
--- a/pkgs/by-name/ar/argotlunar/package.nix
+++ b/pkgs/by-name/ar/argotlunar/package.nix
@@ -13,6 +13,8 @@
 }:
 
 stdenv.mkDerivation {
+  __structuredAttrs = true;
+
   pname = "argotlunar";
   version = "unstable-2026-08-16";
 
@@ -21,7 +23,7 @@ stdenv.mkDerivation {
     repo = "argotlunar";
     rev = "2440c12f02826bd6e563f7287a232997bc1f0313";
     hash = "sha256-pyZV7fzwISAWZzs5A3L2nDJBjoDi1WXongRFCs9F4hg=";
-   };
+  };
 
   strictDeps = true;
 
@@ -54,7 +56,7 @@ stdenv.mkDerivation {
     install -Dm755 build/*.so -t "$out/lib/vst"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Argotlunar VST granulizer with modern fixes";
     homepage = "https://github.com/mourednik/argotlunar";
     license = lib.licenses.gpl2;
