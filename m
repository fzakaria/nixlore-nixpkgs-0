From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] zulu: enable __structuredAttrs and strictDeps
Date: Fri, 07 Aug 2026 14:52:33 +0000
Message-ID: <550199.patch.f49b48c48e30@nixpkgs.nixlore.dev>
In-Reply-To: <550199@nixpkgs.nixlore.dev>
References: <550199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550199/commits/f49b48c48e3047f02a9d7cb9ad5577ca44b37014
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zulu/common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/zulu/common.nix b/pkgs/development/compilers/zulu/common.nix
index 46724ffea83c..88b0f98aa0f8 100644
--- a/pkgs/development/compilers/zulu/common.nix
+++ b/pkgs/development/compilers/zulu/common.nix
@@ -81,6 +81,9 @@ let
     pname = "zulu-${javaPackage}";
     version = dist.jdkVersion;
 
+    __structuredAttrs = true;
+    strictDeps = true;
+
     src = fetchurl {
       url = "https://cdn.azul.com/zulu/bin/zulu${dist.zuluVersion}-${javaPackage}${dist.jdkVersion}-${platform}_${arch}.tar.gz";
       inherit (dist) hash;
