From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nix-heuristic-gc: 0.7.4 -> 0.7.5
Date: Mon, 19 Oct 2026 21:16:56 +0000
Message-ID: <576127.patch.aa40cdfc9144@nixpkgs.nixlore.dev>
In-Reply-To: <576127@nixpkgs.nixlore.dev>
References: <576127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576127/commits/aa40cdfc91442084b88a0aca5916630aa773970c
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch was upstreamed and included in 0.7.5.
---
 .../ni/nix-heuristic-gc/0001-nix-2.35.patch   | 36 -------------------
 pkgs/by-name/ni/nix-heuristic-gc/package.nix  |  9 ++---
 2 files changed, 2 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nix-heuristic-gc/0001-nix-2.35.patch

diff --git a/pkgs/by-name/ni/nix-heuristic-gc/0001-nix-2.35.patch b/pkgs/by-name/ni/nix-heuristic-gc/0001-nix-2.35.patch
deleted file mode 100644
index b7d4c9d0bc40..000000000000
--- a/pkgs/by-name/ni/nix-heuristic-gc/0001-nix-2.35.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff --git a/src/main.cpp b/src/main.cpp
-index 001749c..8a7399a 100644
---- a/src/main.cpp
-+++ b/src/main.cpp
-@@ -148,16 +148,28 @@ PYBIND11_MODULE(libnixstore_wrapper, m) {
-                 nix::GCOptions::GCAction action,
-                 std::optional<nix::StorePathSet> paths_to_delete
-             ){
--                nix::GCOptions options;
-+                nix::GCOptions options{};
-                 options.action = action;
-                 if (paths_to_delete.has_value()) {
-+#if NIX_VERSION_MINOR >= 35
-+                    options.pathsToDelete = nix::GCOptions::SpecificPaths{
-+                        .paths = std::move(paths_to_delete.value()),
-+                        .deleteReferrers = false,
-+                    };
-+#else
-                     options.pathsToDelete = std::move(paths_to_delete.value());
-+#endif
-                 }
- 
-                 nix::GCResults results;
- 
--                // TODO figure out why clang/darwin won't allow casting
--                // to a nix::GcStore and remove this nasty hack
-+                // Work around vtable pinning issue in fixed in nix 2.35 in:
-+                // * https://github.com/NixOS/nix/pull/15770
-+                // * https://github.com/NixOS/nix/pull/15924
-+                // This poses an issue on darwin where typeinfo ends up being copied
-+                // into a dylib and pointer equality of typeinfo makes the dynamic_cast
-+                // fail. This is not an issue on Linux.
-+                // TODO: Get rid of this hack once nix >= 2.35 is used throughout.
-                 try {
-                     dynamic_cast<nix::GcStore&>(store).collectGarbage(options, results);
-                 } catch (const std::bad_cast& e) {
diff --git a/pkgs/by-name/ni/nix-heuristic-gc/package.nix b/pkgs/by-name/ni/nix-heuristic-gc/package.nix
index 51778499b9a6..7f3622b24099 100644
--- a/pkgs/by-name/ni/nix-heuristic-gc/package.nix
+++ b/pkgs/by-name/ni/nix-heuristic-gc/package.nix
@@ -10,20 +10,15 @@
 }:
 python3Packages.buildPythonPackage rec {
   pname = "nix-heuristic-gc";
-  version = "0.7.4";
+  version = "0.7.5";
   format = "setuptools";
   src = fetchFromGitHub {
     owner = "risicle";
     repo = "nix-heuristic-gc";
     tag = "v${version}";
-    hash = "sha256-T/PKn005gkALJP2FfHfWJj5UIRP9IYkvMOT3+kMY3Wo=";
+    hash = "sha256-4w3qQIc/sJYAInwisyYVUERJ5o84qPeGQS1XRG6XYhk=";
   };
 
-  patches = [
-    # https://github.com/risicle/nix-heuristic-gc/pull/17
-    ./0001-nix-2.35.patch
-  ];
-
   # NIX_SYSTEM suggested at
   # https://github.com/NixOS/nixpkgs/issues/386184#issuecomment-2692433531
   env.NIX_SYSTEM = nixVersions.nixComponents_2_35.nix-store.stdenv.hostPlatform.system;
