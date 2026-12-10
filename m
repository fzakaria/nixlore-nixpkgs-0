From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] bonmin: disable ampl when broken (cross)
Date: Thu, 10 Dec 2026 11:41:23 +0000
Message-ID: <600304.patch.e43413391922@nixpkgs.nixlore.dev>
In-Reply-To: <600304@nixpkgs.nixlore.dev>
References: <600304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600304/commits/e4341339192200c085b1d6b7f3bdd2ce7847dc76
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bonmin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bonmin/package.nix b/pkgs/by-name/bo/bonmin/package.nix
index 3b874e46eb32..572520bf8b45 100644
--- a/pkgs/by-name/bo/bonmin/package.nix
+++ b/pkgs/by-name/bo/bonmin/package.nix
@@ -56,12 +56,12 @@ stdenv.mkDerivation (finalAttrs: {
     clp
     ipopt
     lapack
-    libamplsolver
     osi
     zlib
-  ];
+  ]
+  ++ lib.optional (!libamplsolver.meta.broken) libamplsolver;
 
-  configureFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+  configureFlags = lib.optionals (stdenv.hostPlatform.isDarwin && !libamplsolver.meta.broken) [
     "--with-asl-lib=-lipoptamplinterface -lamplsolver"
   ];
 
