From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/36] tclPackages.tcllib: use finalAttrs
Date: Mon, 10 Aug 2026 13:22:31 +0000
Message-ID: <551143.patch.74974de40687@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/74974de4068750b668fad45171e939eea77974a3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix b/pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix
index 1d57dc6ec0c2..45297e2aec47 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix
@@ -6,12 +6,12 @@
   withCritcl ? true,
 }:
 
-mkTclDerivation rec {
+mkTclDerivation (finalAttrs: {
   pname = "tcllib";
   version = "2.0";
 
   src = fetchzip {
-    url = "mirror://sourceforge/tcllib/tcllib-${version}.tar.gz";
+    url = "mirror://sourceforge/tcllib/tcllib-${finalAttrs.version}.tar.gz";
     hash = "sha256-LoY6y7p9n1dXk4eSa/HuyA4bIXa0rN7F2OGESk2tROI=";
   };
 
@@ -35,4 +35,4 @@ mkTclDerivation rec {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ fgaz ];
   };
-}
+})
