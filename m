From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.carton-git-lwt: rename from carton-git
Date: Thu, 30 Apr 2026 09:08:20 +0000
Message-ID: <515014.patch.4146c1f0e99b@nixpkgs.nixlore.dev>
In-Reply-To: <515014@nixpkgs.nixlore.dev>
References: <515014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515014/commits/4146c1f0e99b024439b0473cf0241c309b9e71f1
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/carton/git-lwt.nix          | 29 ++++++++++++++++
 pkgs/development/ocaml-modules/carton/git.nix | 33 -------------------
 pkgs/top-level/ocaml-packages.nix             |  6 ++--
 3 files changed, 31 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/carton/git-lwt.nix
 delete mode 100644 pkgs/development/ocaml-modules/carton/git.nix

diff --git a/pkgs/development/ocaml-modules/carton/git-lwt.nix b/pkgs/development/ocaml-modules/carton/git-lwt.nix
new file mode 100644
index 000000000000..d3696c9acbde
--- /dev/null
+++ b/pkgs/development/ocaml-modules/carton/git-lwt.nix
@@ -0,0 +1,29 @@
+{
+  buildDunePackage,
+  alcotest-lwt,
+  cachet-lwt,
+  carton,
+  carton-lwt,
+  digestif,
+}:
+
+buildDunePackage {
+  pname = "carton-git-lwt";
+
+  inherit (carton) version src;
+
+  propagatedBuildInputs = [
+    cachet-lwt
+    carton
+    carton-lwt
+    digestif
+  ];
+
+  doCheck = true;
+
+  checkInputs = [
+    alcotest-lwt
+  ];
+
+  inherit (carton) meta;
+}
diff --git a/pkgs/development/ocaml-modules/carton/git.nix b/pkgs/development/ocaml-modules/carton/git.nix
deleted file mode 100644
index 331f66bb31f4..000000000000
--- a/pkgs/development/ocaml-modules/carton/git.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  buildDunePackage,
-  carton,
-  carton-lwt,
-  bigstringaf,
-  lwt,
-  fpath,
-  result,
-  fmt,
-  decompress,
-  astring,
-}:
-
-buildDunePackage {
-  pname = "carton-git";
-
-  inherit (carton) version src postPatch;
-  duneVersion = "3";
-
-  propagatedBuildInputs = [
-    carton
-    carton-lwt
-    bigstringaf
-    lwt
-    fpath
-    result
-    fmt
-    decompress
-    astring
-  ];
-
-  inherit (carton) meta;
-}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 5063ac532ce8..4cadc03a0967 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -233,11 +233,9 @@ let
 
         carton = callPackage ../development/ocaml-modules/carton { };
 
-        carton-git = callPackage ../development/ocaml-modules/carton/git.nix { };
+        carton-git-lwt = callPackage ../development/ocaml-modules/carton/git-lwt.nix { };
 
-        carton-lwt = callPackage ../development/ocaml-modules/carton/lwt.nix {
-          git-binary = pkgs.git;
-        };
+        carton-lwt = callPackage ../development/ocaml-modules/carton/lwt.nix { };
 
         cbor = callPackage ../development/ocaml-modules/cbor { };
 
