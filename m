From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rocqPackages.multinomials: use mkRocqDerivation
Date: Thu, 20 Aug 2026 12:22:59 +0000
Message-ID: <554683.patch.d466116ac4c2@nixpkgs.nixlore.dev>
In-Reply-To: <554683@nixpkgs.nixlore.dev>
References: <554683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554683/commits/d466116ac4c270592b54dc7c648c562af8a00eb0
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/multinomials/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocq-modules/multinomials/default.nix b/pkgs/development/rocq-modules/multinomials/default.nix
index 5cf9ba36bcb4..027fbbe70652 100644
--- a/pkgs/development/rocq-modules/multinomials/default.nix
+++ b/pkgs/development/rocq-modules/multinomials/default.nix
@@ -1,6 +1,6 @@
 {
   coq,
-  mkCoqDerivation,
+  mkRocqDerivation,
   mathcomp,
   mathcomp-finmap,
   mathcomp-bigenough,
@@ -8,10 +8,10 @@
   version ? null,
   useDune ? false,
 }@args:
-mkCoqDerivation {
+mkRocqDerivation {
 
   namePrefix = [
-    "coq"
+    "rocq"
     "mathcomp"
   ];
   pname = "multinomials";
@@ -72,6 +72,8 @@ mkCoqDerivation {
     "1.0".hash = "sha256:1qmbxp1h81cy3imh627pznmng0kvv37k4hrwi2faa101s6bcx55m";
   };
 
+  useCoqifVersion = v: v != null && v != "dev" && lib.versions.isLe "2.4.0" v;
+
   useDuneifVersion = lib.versions.range "1.5.3" "2.2.0";
 
   preConfigure = ''
