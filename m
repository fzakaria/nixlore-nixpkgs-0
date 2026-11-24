From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.matrix: disable tests on Darwin
Date: Tue, 24 Nov 2026 07:53:46 +0000
Message-ID: <592462.patch.8a727d574671@nixpkgs.nixlore.dev>
In-Reply-To: <592462@nixpkgs.nixlore.dev>
References: <592462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592462/commits/8a727d574671a35a3084f1cabfa07db4878d62c9
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests inspect a running process with ps(1) on platforms
without /proc. In the Darwin build sandbox ps(1) is not on PATH,
so those tests cannot pass there.

This also fixes the transitive build of nixtamal
---
 pkgs/development/ocaml-modules/mosaic/matrix.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/mosaic/matrix.nix b/pkgs/development/ocaml-modules/mosaic/matrix.nix
index ec0485fe6000..93e970646cc6 100644
--- a/pkgs/development/ocaml-modules/mosaic/matrix.nix
+++ b/pkgs/development/ocaml-modules/mosaic/matrix.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   buildDunePackage,
   mosaic,
   ppx_windtrap,
@@ -18,7 +19,11 @@ buildDunePackage {
     windtrap
   ];
 
-  doCheck = true;
+  # The job-control tests inspect a running process with ps(1) on platforms
+  # without /proc. In the Darwin build sandbox ps(1) is not on PATH, and
+  # macOS refuses its `time` field without an entitlement, so those tests
+  # cannot pass there.
+  doCheck = !stdenv.hostPlatform.isDarwin;
 
   meta = mosaic.meta // {
     description = "Fast, modern terminal toolkit for OCaml";
