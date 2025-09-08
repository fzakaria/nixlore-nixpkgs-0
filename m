From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ocamlPackages.conan-lwt: init at 0.0.6
Date: Mon, 08 Sep 2025 06:21:49 +0000
Message-ID: <441127.patch.849a539d6ed4@nixpkgs.nixlore.dev>
In-Reply-To: <441127@nixpkgs.nixlore.dev>
References: <441127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441127/commits/849a539d6ed4a557e6f8cb8128d427cba9173322
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/conan/lwt.nix | 30 ++++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/conan/lwt.nix

diff --git a/pkgs/development/ocaml-modules/conan/lwt.nix b/pkgs/development/ocaml-modules/conan/lwt.nix
new file mode 100644
index 000000000000..d93c9393d367
--- /dev/null
+++ b/pkgs/development/ocaml-modules/conan/lwt.nix
@@ -0,0 +1,30 @@
+{
+  buildDunePackage,
+  conan,
+  lwt,
+  bigstringaf,
+  alcotest,
+  crowbar,
+  fmt,
+  rresult,
+}:
+
+buildDunePackage {
+  pname = "conan-lwt";
+  inherit (conan) version src meta;
+
+  propagatedBuildInputs = [
+    conan
+    lwt
+    bigstringaf
+  ];
+
+  doCheck = true;
+
+  checkInputs = [
+    alcotest
+    crowbar
+    fmt
+    rresult
+  ];
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index b5d34d236ece..b90d62c5938c 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -274,6 +274,8 @@ let
 
         conan-database = callPackage ../development/ocaml-modules/conan/database.nix { };
 
+        conan-lwt = callPackage ../development/ocaml-modules/conan/lwt.nix { };
+
         conduit = callPackage ../development/ocaml-modules/conduit { };
 
         conduit-async = callPackage ../development/ocaml-modules/conduit/async.nix { };
