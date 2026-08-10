From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/36] tclPackages.zesty: use finalAttrs
Date: Mon, 10 Aug 2026 13:22:41 +0000
Message-ID: <551143.patch.6d71112a5a2c@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/6d71112a5a2c770415baea3c2b32ad9b30a52482
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/ze/zesty/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/ze/zesty/package.nix b/pkgs/development/tcl-modules/by-name/ze/zesty/package.nix
index 738eb0709b94..8fc983ca02bc 100644
--- a/pkgs/development/tcl-modules/by-name/ze/zesty/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ze/zesty/package.nix
@@ -6,14 +6,14 @@
   nix-update-script,
 }:
 
-mkTclDerivation rec {
+mkTclDerivation (finalAttrs: {
   pname = "zesty";
   version = "0.2";
 
   src = fetchFromGitHub {
     owner = "nico-robert";
     repo = "zesty";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-1K3E9rQAXEXegLjp2mZTzwyDXq3lMpDr0DB4I+ACH08=";
   };
 
@@ -38,4 +38,4 @@ mkTclDerivation rec {
     maintainers = with lib.maintainers; [ fgaz ];
     platforms = lib.platforms.all;
   };
-}
+})
