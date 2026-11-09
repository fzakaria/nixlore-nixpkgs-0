From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocaml:_4.14.4_=E2=86=92_4.14.5?=
Date: Mon, 09 Nov 2026 16:43:33 +0000
Message-ID: <585570.patch.678827491ff8@nixpkgs.nixlore.dev>
In-Reply-To: <585570@nixpkgs.nixlore.dev>
References: <585570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585570/commits/678827491ff8a539c535ef6a42e3743e47b7b0f9
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ocaml/4.14.nix                   | 4 ++--
 pkgs/development/ocaml-modules/stdcompat/ocaml-4_14_3.patch | 6 ++++--
 pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix       | 3 ++-
 pkgs/development/tools/ocaml/merlin/4.x.nix                 | 1 +
 4 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/ocaml/4.14.nix b/pkgs/development/compilers/ocaml/4.14.nix
index 9df634cf627a..eb5264aecd53 100644
--- a/pkgs/development/compilers/ocaml/4.14.nix
+++ b/pkgs/development/compilers/ocaml/4.14.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
   major_version = "4";
   minor_version = "14";
-  patch_version = "4";
-  sha256 = "sha256-Ux32KA7PPTAp7UQEhY03wSJHCgTJpBBOa0juT3YvF1w=";
+  patch_version = "5";
+  sha256 = "sha256-hKLVRQhyh2UktBHuh10G5MI4BdKoC/D/AtsukOznbYs=";
 }
diff --git a/pkgs/development/ocaml-modules/stdcompat/ocaml-4_14_3.patch b/pkgs/development/ocaml-modules/stdcompat/ocaml-4_14_3.patch
index 590966f6b239..c4abd221f84d 100644
--- a/pkgs/development/ocaml-modules/stdcompat/ocaml-4_14_3.patch
+++ b/pkgs/development/ocaml-modules/stdcompat/ocaml-4_14_3.patch
@@ -2,21 +2,23 @@ diff --git a/tools/compiler_version.ml b/tools/compiler_version.ml
 index f675a20..c3e7912 100644
 --- a/tools/compiler_version.ml
 +++ b/tools/compiler_version.ml
-@@ -81,6 +81,8 @@ let v4_13_1 = mk 4 13 1
+@@ -81,6 +81,9 @@ let v4_13_1 = mk 4 13 1
  let v4_14_0 = mk 4 14 0
  let v4_14_1 = mk 4 14 1
  let v4_14_2 = mk 4 14 2
 +let v4_14_3 = mk 4 14 3
 +let v4_14_4 = mk 4 14 4
++let v4_14_5 = mk 4 14 5
  let v5_0_0 = mk 5 0 0
  let v5_1_0 = mk 5 1 0
  let v5_1_1 = mk 5 1 1
-@@ -127,6 +129,8 @@ let known_versions =
+@@ -127,6 +129,9 @@ let known_versions =
    v4_14_0;
    v4_14_1;
    v4_14_2;
 +  v4_14_3;
 +  v4_14_4;
++  v4_14_5;
    v5_0_0;
    v5_1_0;
    v5_1_1;
diff --git a/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix b/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix
index b3c2ec45e6ee..8ba1f20dda28 100644
--- a/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix
+++ b/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix
@@ -59,6 +59,7 @@ buildDunePackage {
     maintainers = [ lib.maintainers.vbgl ];
     mainProgram = "js_of_ocaml";
     broken =
-      (ocaml.version == "4.14.3" || ocaml.version == "4.14.4") && !lib.versionAtLeast version "6.0.0";
+      (ocaml.version == "4.14.3" || ocaml.version == "4.14.4" || ocaml.version == "4.14.5")
+      && !lib.versionAtLeast version "6.0.0";
   };
 }
diff --git a/pkgs/development/tools/ocaml/merlin/4.x.nix b/pkgs/development/tools/ocaml/merlin/4.x.nix
index 947c7a99aa5f..4f62dbb80fd6 100644
--- a/pkgs/development/tools/ocaml/merlin/4.x.nix
+++ b/pkgs/development/tools/ocaml/merlin/4.x.nix
@@ -26,6 +26,7 @@
       "4.14.2" = "4.19-414";
       "4.14.3" = "4.19-414";
       "4.14.4" = "4.19-414";
+      "4.14.5" = "4.19-414";
       "5.0.0" = "4.14-500";
       "5.1.0" = "4.17.1-501";
       "5.1.1" = "4.17.1-501";
