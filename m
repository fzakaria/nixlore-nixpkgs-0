From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] rocqPackages.mathcomp: fix Coq shim selection
Date: Tue, 14 Jul 2026 13:28:48 +0000
Message-ID: <541797.patch.a162c0b8e614@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797/commits/a162c0b8e614fb0c73ae49ddc63fd6c0086942c1
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/mathcomp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/mathcomp/default.nix b/pkgs/development/rocq-modules/mathcomp/default.nix
index 322e28553ce2..e08e3878d562 100644
--- a/pkgs/development/rocq-modules/mathcomp/default.nix
+++ b/pkgs/development/rocq-modules/mathcomp/default.nix
@@ -153,7 +153,7 @@ let
           ''
           + lib.optionalString (package == "all") pkgallMake;
 
-          useCoqifVersion = lib.versions.isLt "2.4.0";
+          useCoqifVersion = v: v != null && v != "dev" && lib.versions.isLt "2.4.0" v;
 
           meta = {
             homepage = "https://math-comp.github.io/";
