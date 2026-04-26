From: "damhiya" <damhiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] coqPackages.mathcomp: add version guard
Date: Sun, 26 Apr 2026 10:56:48 +0000
Message-ID: <513668.patch.efb360618b33@nixpkgs.nixlore.dev>
In-Reply-To: <513668@nixpkgs.nixlore.dev>
References: <513668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513668/commits/efb360618b33c2550f498075dbb48025a6971c14
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/mathcomp/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/mathcomp/default.nix b/pkgs/development/coq-modules/mathcomp/default.nix
index f89d9bbae9e5..142a3c7f0e79 100644
--- a/pkgs/development/coq-modules/mathcomp/default.nix
+++ b/pkgs/development/coq-modules/mathcomp/default.nix
@@ -243,9 +243,11 @@ let
       );
     in
     patched-derivation5;
+  useRocqPackages =
+    if builtins.isNull version then coq.rocqPackages ? mathcomp else lib.versionAtLeast version "2.5.0";
 in
 # this is just a wrapper for rocqPackages.mathcomp for Rocq >= 9.0
-if coq.rocqPackages ? mathcomp && version != "2.3.0" && version != "2.4.0" then
+if useRocqPackages then
   let
     mc = coq.rocqPackages.mathcomp.override {
       inherit version withDoc single;
