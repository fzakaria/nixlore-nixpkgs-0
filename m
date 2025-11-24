From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.conan-cli: fix darwin build
Date: Mon, 24 Nov 2025 14:26:48 +0000
Message-ID: <464595.patch.06119b92cebd@nixpkgs.nixlore.dev>
In-Reply-To: <464595@nixpkgs.nixlore.dev>
References: <464595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464595/commits/06119b92cebdec037406e221cdaddb913f746eb3
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/conan/cli.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/conan/cli.nix b/pkgs/development/ocaml-modules/conan/cli.nix
index 16fca5832331..93b3a6856dc8 100644
--- a/pkgs/development/ocaml-modules/conan/cli.nix
+++ b/pkgs/development/ocaml-modules/conan/cli.nix
@@ -1,5 +1,8 @@
 {
+  lib,
+  stdenv,
   buildDunePackage,
+  darwin,
   conan-unix,
   dune-site,
   alcotest,
@@ -24,7 +27,12 @@ buildDunePackage {
     export DUNE_CACHE=disabled
   '';
 
-  nativeCheckInputs = [ conan-database ];
+  nativeCheckInputs = [
+    conan-database
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.sigtool # codesign
+  ];
 
   checkInputs = [
     alcotest
