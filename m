From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/36] tclPackages.tclcsv: use finalAttrs
Date: Mon, 10 Aug 2026 13:22:29 +0000
Message-ID: <551143.patch.bd8745aace09@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/bd8745aace0914a1cb6b3bd47c0ec0759597b898
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/tc/tclcsv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/tc/tclcsv/package.nix b/pkgs/development/tcl-modules/by-name/tc/tclcsv/package.nix
index d6fd55c06ad5..aee4002cba1a 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tclcsv/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tclcsv/package.nix
@@ -4,12 +4,12 @@
   fetchzip,
 }:
 
-mkTclDerivation rec {
+mkTclDerivation (finalAttrs: {
   pname = "tclcsv";
   version = "2.4.3";
 
   src = fetchzip {
-    url = "mirror://sourceforge/tclcsv/tclcsv${version}-src.tar.gz";
+    url = "mirror://sourceforge/tclcsv/tclcsv${finalAttrs.version}-src.tar.gz";
     hash = "sha256-bNRMgIyUSy4TnOGq9FPCXr79NIkcRfy2SqO5/i+DC/w=";
   };
 
@@ -21,4 +21,4 @@ mkTclDerivation rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fgaz ];
   };
-}
+})
