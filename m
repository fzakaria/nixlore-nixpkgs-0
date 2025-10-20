From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/45] fetchDenoDeps: add myself as maintainer
Date: Mon, 20 Oct 2025 16:53:06 +0000
Message-ID: <453904.patch.e6fb6a04f280@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/e6fb6a04f2804b5fa14d4978ccdd546962c164a8
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                                           |  4 ++++
 maintainers/maintainer-list.nix                     |  5 +++++
 pkgs/build-support/deno/fetch-deno-deps/default.nix | 12 ++++++++++++
 3 files changed, 21 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index c21cb14fe11e..42f36f977706 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -433,6 +433,10 @@ pkgs/by-name/fo/forgejo/                @adamcstephens @bendlas @emilylange
 /doc/languages-frameworks/javascript.section.md @winterqt
 /pkgs/development/tools/pnpm                    @Scrumplex @gepbird
 
+# Deno
+/pkgs/build-support/deno      @aMOPel
+/pkgs/test/build-deno-package @aMOPel
+
 # OCaml
 /pkgs/build-support/ocaml           @ulrikstrid
 /pkgs/development/compilers/ocaml   @ulrikstrid
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5a751a36b1f6..d7d500ea9c52 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1460,6 +1460,11 @@
     githubId = 5149377;
     name = "Amine Chikhaoui";
   };
+  aMOPel = {
+    github = "aMOPel";
+    githubId = 36712072;
+    name = "aMOPel";
+  };
   amozeo = {
     email = "wroclaw223@outlook.com";
     github = "amozeo";
diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
index 2a97b44b08a9..06569a76425d 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/default.nix
+++ b/pkgs/build-support/deno/fetch-deno-deps/default.nix
@@ -29,6 +29,10 @@ let
       nativeBuildInputs = [
         fetch-deno-deps-scripts
       ];
+
+      meta = {
+        maintainers = [ lib.maintainers.aMOPel ];
+      };
     };
 
   singleFodFetcher =
@@ -63,6 +67,10 @@ let
       outputHashMode = "recursive";
       outputHash = hash;
       outputHashAlgo = "sha256";
+
+      meta = {
+        maintainers = [ lib.maintainers.aMOPel ];
+      };
     };
 
   # this derivation only meant to be used, if the dependency dir is needed outside of buildDenoPackage
@@ -98,6 +106,10 @@ let
         file-structure-transformer-npm --in-path "${fetched}/$npmJsonName" --cache-path $DENO_DIR
         file-structure-transformer-vendor --cache-path $DENO_DIR --vendor-path $vendorDir --url-file-map "${fetched}/$vendorJsonName"
       '';
+
+      meta = {
+        maintainers = [ lib.maintainers.aMOPel ];
+      };
     };
 
 in
