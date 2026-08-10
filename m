From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/36] tclPackages.ruff: use finalAttrs
Date: Mon, 10 Aug 2026 13:22:26 +0000
Message-ID: <551143.patch.7c7da40f6b1f@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/7c7da40f6b1faae9825e18c883b936be4144f9a6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/ru/ruff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/ru/ruff/package.nix b/pkgs/development/tcl-modules/by-name/ru/ruff/package.nix
index 62670a6d1169..55658558708e 100644
--- a/pkgs/development/tcl-modules/by-name/ru/ruff/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ru/ruff/package.nix
@@ -5,12 +5,12 @@
   tcllib,
 }:
 
-mkTclDerivation rec {
+mkTclDerivation (finalAttrs: {
   pname = "ruff";
   version = "2.4.2";
 
   src = fetchzip {
-    url = "mirror://sourceforge/magicsplat/ruff/ruff-${version}.tgz";
+    url = "mirror://sourceforge/magicsplat/ruff/ruff-${finalAttrs.version}.tgz";
     hash = "sha256-BeO0YtFDSg3e0ehdcpbojAw6WsInkiiHh01I0bYOkRY=";
   };
 
@@ -41,4 +41,4 @@ mkTclDerivation rec {
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ fgaz ];
   };
-}
+})
