From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/36] eltclsh: use finalAttrs, tag
Date: Mon, 10 Aug 2026 13:22:15 +0000
Message-ID: <551143.patch.f6e934e44d7e@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/f6e934e44d7e3d8ef6804021a076d0e0dc30e658
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/eltclsh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/eltclsh/package.nix b/pkgs/by-name/el/eltclsh/package.nix
index b4308bf60159..6bd7c5eaf601 100644
--- a/pkgs/by-name/el/eltclsh/package.nix
+++ b/pkgs/by-name/el/eltclsh/package.nix
@@ -9,13 +9,13 @@
   tk,
 }:
 
-tcl.mkTclDerivation rec {
+tcl.mkTclDerivation (finalAttrs: {
   pname = "eltclsh";
   version = "1.20";
 
   src = fetchgit {
     url = "https://git.openrobots.org/robots/eltclsh.git";
-    rev = "eltclsh-${version}";
+    tag = "eltclsh-${finalAttrs.version}";
     hash = "sha256-kNUT190DkY+NNUmBwHfSxgBLbSyc0MutVDLsRh7kFDE=";
   };
 
@@ -46,4 +46,4 @@ tcl.mkTclDerivation rec {
     maintainers = with lib.maintainers; [ iwanb ];
     platforms = lib.platforms.all;
   };
-}
+})
