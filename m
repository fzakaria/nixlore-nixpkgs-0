From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ocamlPackages.conan-unix: init at 0.0.6
Date: Mon, 08 Sep 2025 06:21:50 +0000
Message-ID: <441127.patch.97f26a137557@nixpkgs.nixlore.dev>
In-Reply-To: <441127@nixpkgs.nixlore.dev>
References: <441127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441127/commits/97f26a137557ea9c509cb4a77c0f7d389473a5e4
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/conan/unix.nix | 32 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/conan/unix.nix

diff --git a/pkgs/development/ocaml-modules/conan/unix.nix b/pkgs/development/ocaml-modules/conan/unix.nix
new file mode 100644
index 000000000000..5a5825bc69bf
--- /dev/null
+++ b/pkgs/development/ocaml-modules/conan/unix.nix
@@ -0,0 +1,32 @@
+{
+  buildDunePackage,
+  fetchpatch,
+  conan,
+  alcotest,
+  crowbar,
+  fmt,
+  rresult,
+}:
+
+buildDunePackage {
+  pname = "conan-unix";
+  inherit (conan) version src meta;
+
+  patches = fetchpatch {
+    url = "https://github.com/mirage/conan/commit/16872a71be3ef2870d32df849e7abcbaec4fe95d.patch";
+    hash = "sha256-/j9nNGOklzNrdIPW7SMNhKln9EMXiXmvPmNRpXc/l/Y=";
+  };
+
+  propagatedBuildInputs = [
+    conan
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
index b90d62c5938c..a3fc90bb739e 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -276,6 +276,8 @@ let
 
         conan-lwt = callPackage ../development/ocaml-modules/conan/lwt.nix { };
 
+        conan-unix = callPackage ../development/ocaml-modules/conan/unix.nix { };
+
         conduit = callPackage ../development/ocaml-modules/conduit { };
 
         conduit-async = callPackage ../development/ocaml-modules/conduit/async.nix { };
