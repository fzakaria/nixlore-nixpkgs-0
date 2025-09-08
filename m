From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ocamlPackages.conan-cli: init at 0.0.6
Date: Mon, 08 Sep 2025 06:21:51 +0000
Message-ID: <441127.patch.4a5351c425cf@nixpkgs.nixlore.dev>
In-Reply-To: <441127@nixpkgs.nixlore.dev>
References: <441127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441127/commits/4a5351c425cf3fbc1c0ba5376446f641dd35926f
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/conan/cli.nix | 36 ++++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/conan/cli.nix

diff --git a/pkgs/development/ocaml-modules/conan/cli.nix b/pkgs/development/ocaml-modules/conan/cli.nix
new file mode 100644
index 000000000000..16fca5832331
--- /dev/null
+++ b/pkgs/development/ocaml-modules/conan/cli.nix
@@ -0,0 +1,36 @@
+{
+  buildDunePackage,
+  conan-unix,
+  dune-site,
+  alcotest,
+  conan-database,
+  crowbar,
+  fmt,
+  rresult,
+}:
+
+buildDunePackage {
+  pname = "conan-cli";
+  inherit (conan-unix) version src meta;
+
+  buildInputs = [
+    conan-unix
+    dune-site
+  ];
+
+  doCheck = true;
+
+  preCheck = ''
+    export DUNE_CACHE=disabled
+  '';
+
+  nativeCheckInputs = [ conan-database ];
+
+  checkInputs = [
+    alcotest
+    conan-database
+    crowbar
+    fmt
+    rresult
+  ];
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index a3fc90bb739e..8f73953f7644 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -272,6 +272,8 @@ let
 
         conan = callPackage ../development/ocaml-modules/conan { };
 
+        conan-cli = callPackage ../development/ocaml-modules/conan/cli.nix { };
+
         conan-database = callPackage ../development/ocaml-modules/conan/database.nix { };
 
         conan-lwt = callPackage ../development/ocaml-modules/conan/lwt.nix { };
