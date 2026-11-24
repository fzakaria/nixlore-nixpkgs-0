From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lapack: enable strictDeps, enable structuredAttrs
Date: Tue, 24 Nov 2026 14:32:03 +0000
Message-ID: <592591.patch.8ced74bcf7ef@nixpkgs.nixlore.dev>
In-Reply-To: <592591@nixpkgs.nixlore.dev>
References: <592591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592591/commits/8ced74bcf7ef6931346761c054f96058090a9313
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lapack/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/la/lapack/package.nix b/pkgs/by-name/la/lapack/package.nix
index 41ad359d895e..3165e68cf1b0 100644
--- a/pkgs/by-name/la/lapack/package.nix
+++ b/pkgs/by-name/la/lapack/package.nix
@@ -40,6 +40,9 @@ stdenv.mkDerivation {
     "dev"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = (lapackProvider'.meta or { }) // {
     description = "${lib.getName lapackProvider'} with just the LAPACK C and FORTRAN ABI";
   };
