From: "eihqnh" <eihqnh@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samply: fix build with sys lib
Date: Sun, 08 Nov 2026 17:11:50 +0000
Message-ID: <585009.patch.ce70fe01e4f3@nixpkgs.nixlore.dev>
In-Reply-To: <585009@nixpkgs.nixlore.dev>
References: <585009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585009/commits/ce70fe01e4f36db02fa07dd0e3c6ca598b49a804
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/samply/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sa/samply/package.nix b/pkgs/by-name/sa/samply/package.nix
index df30b65d0784..d1e28c1cbf1d 100644
--- a/pkgs/by-name/sa/samply/package.nix
+++ b/pkgs/by-name/sa/samply/package.nix
@@ -4,6 +4,7 @@
   fetchCrate,
   versionCheckHook,
   nix-update-script,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -17,6 +18,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-mQykzO9Ldokd3PZ1fY4pK/GtLmYMVas2iHj1Pqi9WqQ=";
 
+  buildInputs = [ sqlite ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
