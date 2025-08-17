From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.RcppPlanc: fixed build
Date: Sun, 17 Aug 2025 18:37:17 +0000
Message-ID: <434525.patch.fec90a65ab5f@nixpkgs.nixlore.dev>
In-Reply-To: <434525@nixpkgs.nixlore.dev>
References: <434525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434525/commits/fec90a65ab5fb6aa1d6dd1ee7093560b2e6ec3f4
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 724a44285919..a51c599cc2d6 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2454,6 +2454,22 @@ let
       };
     });
 
+    RcppPlanc =
+      let
+        hwlocSrc = fetchurl {
+          url = "https://download.open-mpi.org/release/hwloc/v2.12/hwloc-2.12.1.tar.gz";
+          sha256 = "sha256-/6AsOjCCdakzn76SrdBU+sjpoAy4/oxTNACUASy3xjM=";
+        };
+      in
+      old.RcppPlanc.overrideAttrs (attrs: {
+        preConfigure = ''
+          mkdir -p src/build/hwloc-prefix/src
+          ln -s ${hwlocSrc} src/build/hwloc-prefix/src/hwloc-2.12.1.tar.gz
+        '';
+        nativeBuildInputs = attrs.nativeBuildInputs ++ [ pkgs.cmake pkgs.which ];
+        buildInputs = attrs.buildInputs ++ [ pkgs.hdf5.dev ];
+      });
+
     rstan = old.rstan.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -DBOOST_PHOENIX_NO_VARIADIC_EXPRESSION";
