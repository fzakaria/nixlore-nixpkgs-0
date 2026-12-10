From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] ipopt: disable ampl when broken (cross)
Date: Thu, 10 Dec 2026 11:41:22 +0000
Message-ID: <600304.patch.09bb4b506c93@nixpkgs.nixlore.dev>
In-Reply-To: <600304@nixpkgs.nixlore.dev>
References: <600304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600304/commits/09bb4b506c9315a1e4d2ef633cc669b68e024e3c
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipopt/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ip/ipopt/package.nix b/pkgs/by-name/ip/ipopt/package.nix
index a32442a52d70..ce70606821a0 100644
--- a/pkgs/by-name/ip/ipopt/package.nix
+++ b/pkgs/by-name/ip/ipopt/package.nix
@@ -6,7 +6,7 @@
   blas,
   lapack,
   gfortran,
-  enableAMPL ? true,
+  enableAMPL ? !libamplsolver.meta.broken,
   libamplsolver,
   enableMUMPS ? true,
   mumps,
