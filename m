From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] blas: enable strictDeps, structuredAttrs
Date: Tue, 24 Nov 2026 14:47:09 +0000
Message-ID: <592606.patch.cf533bbdd3cc@nixpkgs.nixlore.dev>
In-Reply-To: <592606@nixpkgs.nixlore.dev>
References: <592606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592606/commits/cf533bbdd3cc33ae9f0b42015688604303ce6bc1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blas/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bl/blas/package.nix b/pkgs/by-name/bl/blas/package.nix
index c0023957bcea..24627118a518 100644
--- a/pkgs/by-name/bl/blas/package.nix
+++ b/pkgs/by-name/bl/blas/package.nix
@@ -191,6 +191,9 @@ stdenv.mkDerivation {
     checkPhaseThreadLimitHook
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = (blasProvider'.meta or { }) // {
     description = "${lib.getName blasProvider} with just the BLAS C and FORTRAN ABI";
   };
