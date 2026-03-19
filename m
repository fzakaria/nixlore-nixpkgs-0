From: "Elliot Cameron" <camerone@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mpich: drop now-fixed fortran workaround
Date: Thu, 19 Mar 2026 15:19:51 +0000
Message-ID: <501334.patch.8c344522c290@nixpkgs.nixlore.dev>
In-Reply-To: <501334@nixpkgs.nixlore.dev>
References: <501334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501334/commits/8c344522c290e09b4c9e7e7e456920e05f5a3501
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mpich/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
index f9d236b6a568..14354ced05c3 100644
--- a/pkgs/development/libraries/mpich/default.nix
+++ b/pkgs/development/libraries/mpich/default.nix
@@ -57,10 +57,6 @@ stdenv.mkDerivation rec {
     "--enable-shared"
     "--with-pm=${withPmStr}"
   ]
-  ++ lib.optionals (lib.versionAtLeast gfortran.version "10") [
-    "FFLAGS=-fallow-argument-mismatch" # https://github.com/pmodels/mpich/issues/4300
-    "FCFLAGS=-fallow-argument-mismatch"
-  ]
   ++ lib.optionals pmixSupport [
     "--with-pmix"
   ];
