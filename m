From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/36] tclPackages.tdom: use finalAttrs
Date: Mon, 10 Aug 2026 13:22:37 +0000
Message-ID: <551143.patch.9e2ecb9e7207@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/9e2ecb9e7207f60d095a6742a88dc00be4dee537
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/td/tdom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/td/tdom/package.nix b/pkgs/development/tcl-modules/by-name/td/tdom/package.nix
index e5c74a2a7811..362bc2f958be 100644
--- a/pkgs/development/tcl-modules/by-name/td/tdom/package.nix
+++ b/pkgs/development/tcl-modules/by-name/td/tdom/package.nix
@@ -7,12 +7,12 @@
   pkg-config,
 }:
 
-mkTclDerivation rec {
+mkTclDerivation (finalAttrs: {
   pname = "tdom";
   version = "0.9.6";
 
   src = fetchzip {
-    url = "https://tdom.org/downloads/tdom-${version}-src.tgz";
+    url = "https://tdom.org/downloads/tdom-${finalAttrs.version}-src.tgz";
     hash = "sha256-zN855tb9JQUtcB7K1DeAjUBrqhoNH44KbeHwp3qewqw=";
   };
 
@@ -37,4 +37,4 @@ mkTclDerivation rec {
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ fgaz ];
   };
-}
+})
