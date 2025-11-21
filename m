From: "fettgoenner" <paulmatti@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] disable scipopt-zimpl on macos by default
Date: Fri, 21 Nov 2025 18:31:06 +0000
Message-ID: <463827.patch.e0c7613a0f89@nixpkgs.nixlore.dev>
In-Reply-To: <463827@nixpkgs.nixlore.dev>
References: <463827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463827/commits/e0c7613a0f8986ca94029a1432eb8a222c140939
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-scip/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scipopt-scip/package.nix b/pkgs/by-name/sc/scipopt-scip/package.nix
index 5194305cc1db..10797f2705d2 100644
--- a/pkgs/by-name/sc/scipopt-scip/package.nix
+++ b/pkgs/by-name/sc/scipopt-scip/package.nix
@@ -15,6 +15,7 @@
   gfortran,
   criterion,
   mpfr,
+  enableZimpl ? (!stdenv.hostPlatform.isDarwin),
 }:
 
 stdenv.mkDerivation rec {
@@ -33,7 +34,6 @@ stdenv.mkDerivation rec {
   buildInputs = [
     scipopt-soplex
     scipopt-papilo
-    scipopt-zimpl
     ipopt
     gmp
     readline
@@ -42,7 +42,9 @@ stdenv.mkDerivation rec {
     boost
     gfortran
     criterion
-  ];
+  ] ++ lib.optional enableZimpl scipopt-zimpl;
+
+  cmakeFlags = lib.optional (!enableZimpl) "-DZIMPL=OFF";
 
   propagatedBuildInputs = [ mpfr ];
 
