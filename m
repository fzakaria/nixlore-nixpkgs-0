From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dasm: fix `gcc-15` build failure
Date: Mon, 26 Jan 2026 22:06:12 +0000
Message-ID: <484178.patch.9bbc3317e122@nixpkgs.nixlore.dev>
In-Reply-To: <484178@nixpkgs.nixlore.dev>
References: <484178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484178/commits/9bbc3317e122058d2ee67563ef7317f148d8af06
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails on `master` as
https://hydra.nixos.org/build/319895350:

    exp.c:617:10: error: too many arguments to function 'Opdis[Opi]'; expected 0, have 2
      617 |         (*Opdis[Opi]_unary)(Argstack[Argi], Argflags[Argi]);
          |         ~^~~~~~~~~~~~~~~~~~ ~~~~~~~~~~~~~~
---
 pkgs/by-name/da/dasm/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/da/dasm/package.nix b/pkgs/by-name/da/dasm/package.nix
index 688465cad182..e636bb4af82c 100644
--- a/pkgs/by-name/da/dasm/package.nix
+++ b/pkgs/by-name/da/dasm/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation rec {
@@ -15,6 +16,15 @@ stdenv.mkDerivation rec {
     sha256 = "1bna0bj503xyn5inwzzsrsgi9qg8p20by4dfk7azj91ynw56pl41";
   };
 
+  patches = [
+    # Pull upstream gcc-15 build fix.
+    (fetchpatch {
+      name = "gcc-15.patch";
+      url = "https://github.com/dasm-assembler/dasm/commit/ed21db28a0e9693c455d6491cdc120a5936b007a.patch";
+      hash = "sha256-CR5/Cs82JN63TmMRt398iWlMdt0QaLL7N2bbOiCAz9s=";
+    })
+  ];
+
   configurePhase = false;
   installPhase = ''
     mkdir -p $out/bin
