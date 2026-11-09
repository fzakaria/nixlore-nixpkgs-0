From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/4]_ocamlPackages.irmin-tezos:_disable_tests_with_alcot?= =?utf-8?q?est_=E2=89=A5_1.10?=
Date: Mon, 09 Nov 2026 13:37:15 +0000
Message-ID: <585466.patch.ff638f2b7fd3@nixpkgs.nixlore.dev>
In-Reply-To: <585466@nixpkgs.nixlore.dev>
References: <585466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585466/commits/ff638f2b7fd3d43cb365d6853f7600d774efb8e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/irmin/tezos.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/irmin/tezos.nix b/pkgs/development/ocaml-modules/irmin/tezos.nix
index cd7a108d84d8..dd465b043624 100644
--- a/pkgs/development/ocaml-modules/irmin/tezos.nix
+++ b/pkgs/development/ocaml-modules/irmin/tezos.nix
@@ -41,7 +41,7 @@ buildDunePackage {
     fpath
   ];
 
-  doCheck = true;
+  doCheck = lib.versionOlder alcotest.version "1.10";
 
   meta = irmin.meta // {
     description = "Irmin implementation of the Tezos context hash specification";
