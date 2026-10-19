From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nix-heuristic-gc: build with nix 2.35
Date: Mon, 19 Oct 2026 21:16:50 +0000
Message-ID: <576127.patch.7e9a67d69775@nixpkgs.nixlore.dev>
In-Reply-To: <576127@nixpkgs.nixlore.dev>
References: <576127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576127/commits/7e9a67d69775539797bb1e12abe685a137bb6cf7
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue which previously plagued darwin builds of nix-heuristic-gc (related
to dynamic_cast not working due to lack of vtable pinning in Nix) is finally solved.
---
 .../ni/nix-heuristic-gc/0001-nix-2.35.patch   | 36 +++++++++++++++++++
 pkgs/by-name/ni/nix-heuristic-gc/package.nix  | 11 ++++--
 2 files changed, 44 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ni/nix-heuristic-gc/0001-nix-2.35.patch

diff --git a/pkgs/by-name/ni/nix-heuristic-gc/0001-nix-2.35.patch b/pkgs/by-name/ni/nix-heuristic-gc/0001-nix-2.35.patch
new file mode 100644
index 000000000000..b7d4c9d0bc40
--- /dev/null
+++ b/pkgs/by-name/ni/nix-heuristic-gc/0001-nix-2.35.patch
@@ -0,0 +1,36 @@
+diff --git a/src/main.cpp b/src/main.cpp
+index 001749c..8a7399a 100644
+--- a/src/main.cpp
++++ b/src/main.cpp
+@@ -148,16 +148,28 @@ PYBIND11_MODULE(libnixstore_wrapper, m) {
+                 nix::GCOptions::GCAction action,
+                 std::optional<nix::StorePathSet> paths_to_delete
+             ){
+-                nix::GCOptions options;
++                nix::GCOptions options{};
+                 options.action = action;
+                 if (paths_to_delete.has_value()) {
++#if NIX_VERSION_MINOR >= 35
++                    options.pathsToDelete = nix::GCOptions::SpecificPaths{
++                        .paths = std::move(paths_to_delete.value()),
++                        .deleteReferrers = false,
++                    };
++#else
+                     options.pathsToDelete = std::move(paths_to_delete.value());
++#endif
+                 }
+ 
+                 nix::GCResults results;
+ 
+-                // TODO figure out why clang/darwin won't allow casting
+-                // to a nix::GcStore and remove this nasty hack
++                // Work around vtable pinning issue in fixed in nix 2.35 in:
++                // * https://github.com/NixOS/nix/pull/15770
++                // * https://github.com/NixOS/nix/pull/15924
++                // This poses an issue on darwin where typeinfo ends up being copied
++                // into a dylib and pointer equality of typeinfo makes the dynamic_cast
++                // fail. This is not an issue on Linux.
++                // TODO: Get rid of this hack once nix >= 2.35 is used throughout.
+                 try {
+                     dynamic_cast<nix::GcStore&>(store).collectGarbage(options, results);
+                 } catch (const std::bad_cast& e) {
diff --git a/pkgs/by-name/ni/nix-heuristic-gc/package.nix b/pkgs/by-name/ni/nix-heuristic-gc/package.nix
index 77e7aecbadb6..51778499b9a6 100644
--- a/pkgs/by-name/ni/nix-heuristic-gc/package.nix
+++ b/pkgs/by-name/ni/nix-heuristic-gc/package.nix
@@ -19,14 +19,19 @@ python3Packages.buildPythonPackage rec {
     hash = "sha256-T/PKn005gkALJP2FfHfWJj5UIRP9IYkvMOT3+kMY3Wo=";
   };
 
+  patches = [
+    # https://github.com/risicle/nix-heuristic-gc/pull/17
+    ./0001-nix-2.35.patch
+  ];
+
   # NIX_SYSTEM suggested at
   # https://github.com/NixOS/nixpkgs/issues/386184#issuecomment-2692433531
-  env.NIX_SYSTEM = nixVersions.nixComponents_2_31.nix-store.stdenv.hostPlatform.system;
+  env.NIX_SYSTEM = nixVersions.nixComponents_2_35.nix-store.stdenv.hostPlatform.system;
 
   buildInputs = [
     boost
-    nixVersions.nixComponents_2_31.nix-store
-    nixVersions.nixComponents_2_31.nix-main
+    nixVersions.nixComponents_2_35.nix-store
+    nixVersions.nixComponents_2_35.nix-main
     python3Packages.pybind11
     python3Packages.setuptools
   ];
