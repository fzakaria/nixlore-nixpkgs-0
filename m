From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ocamlPackages.conan-database: init at 0.0.6
Date: Mon, 08 Sep 2025 06:21:48 +0000
Message-ID: <441127.patch.3e288f75e83d@nixpkgs.nixlore.dev>
In-Reply-To: <441127@nixpkgs.nixlore.dev>
References: <441127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441127/commits/3e288f75e83d6ebc03f1e7dab4599270b2c90ddd
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/conan/database.nix          | 28 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/conan/database.nix

diff --git a/pkgs/development/ocaml-modules/conan/database.nix b/pkgs/development/ocaml-modules/conan/database.nix
new file mode 100644
index 000000000000..d268f302b115
--- /dev/null
+++ b/pkgs/development/ocaml-modules/conan/database.nix
@@ -0,0 +1,28 @@
+{
+  buildDunePackage,
+  conan,
+  alcotest,
+  crowbar,
+  fmt,
+  rresult,
+}:
+
+buildDunePackage {
+  pname = "conan-database";
+  inherit (conan) version src;
+
+  propagatedBuildInputs = [ conan ];
+
+  doCheck = true;
+
+  checkInputs = [
+    alcotest
+    crowbar
+    fmt
+    rresult
+  ];
+
+  meta = conan.meta // {
+    description = "Database of decision trees to recognize MIME type";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index fa10316c7067..b5d34d236ece 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -272,6 +272,8 @@ let
 
         conan = callPackage ../development/ocaml-modules/conan { };
 
+        conan-database = callPackage ../development/ocaml-modules/conan/database.nix { };
+
         conduit = callPackage ../development/ocaml-modules/conduit { };
 
         conduit-async = callPackage ../development/ocaml-modules/conduit/async.nix { };
