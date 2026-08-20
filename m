From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rocqPackages.odd-order: use mkRocqDerivation
Date: Thu, 20 Aug 2026 12:22:58 +0000
Message-ID: <554683.patch.b15e19c0932c@nixpkgs.nixlore.dev>
In-Reply-To: <554683@nixpkgs.nixlore.dev>
References: <554683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554683/commits/b15e19c0932c53dcaa06a526f1a4e02507cac077
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/odd-order/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocq-modules/odd-order/default.nix b/pkgs/development/rocq-modules/odd-order/default.nix
index 7c9f3044069f..c90684312d9a 100644
--- a/pkgs/development/rocq-modules/odd-order/default.nix
+++ b/pkgs/development/rocq-modules/odd-order/default.nix
@@ -1,12 +1,12 @@
 {
   lib,
   coq,
-  mkCoqDerivation,
+  mkRocqDerivation,
   mathcomp-group-representation,
   version ? null,
 }:
 
-mkCoqDerivation {
+mkRocqDerivation {
   pname = "odd-order";
   owner = "math-comp";
 
@@ -44,6 +44,8 @@ mkCoqDerivation {
       ]
       null;
 
+  useCoqifVersion = v: v != null && v != "dev" && lib.versions.isLe "2.4.0" v;
+
   propagatedBuildInputs = [
     mathcomp-group-representation
   ];
