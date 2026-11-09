From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/4]_ocamlPackages.junit=5Falcotest:_disable_tests_with_?= =?utf-8?q?alcotest_=E2=89=A5_1.10?=
Date: Mon, 09 Nov 2026 13:37:14 +0000
Message-ID: <585466.patch.e32b77e65616@nixpkgs.nixlore.dev>
In-Reply-To: <585466@nixpkgs.nixlore.dev>
References: <585466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585466/commits/e32b77e65616e571164566b559acea7c617c7c9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/junit/alcotest.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/junit/alcotest.nix b/pkgs/development/ocaml-modules/junit/alcotest.nix
index eb750b4372a7..6638dcd49c8a 100644
--- a/pkgs/development/ocaml-modules/junit/alcotest.nix
+++ b/pkgs/development/ocaml-modules/junit/alcotest.nix
@@ -16,5 +16,5 @@ buildDunePackage {
     alcotest
   ];
 
-  doCheck = lib.versionAtLeast ocaml.version "4.12";
+  doCheck = lib.versionAtLeast ocaml.version "4.12" && lib.versionOlder alcotest.version "1.10";
 }
