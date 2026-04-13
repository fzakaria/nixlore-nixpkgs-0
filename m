From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] zls: modernize; add zls_0_16
Date: Mon, 13 Apr 2026 20:40:37 +0000
Message-ID: <509719.patch.208a24bfa51b@nixpkgs.nixlore.dev>
In-Reply-To: <509719@nixpkgs.nixlore.dev>
References: <509719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509719/commits/208a24bfa51b877bec6f44a3061529820221acf0
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modernize by using `zigBuildFlags` instead of linking deps in
`postConfigure`.

Add zls_0_16.
Release Notes: https://zigtools.org/zls/releases/0.16.0/
Diff: https://github.com/zigtools/zls/compare/0.15.1...0.16.0
---
 pkgs/development/tools/zls/default.nix   | 34 +++++++++++++++++++-----
 pkgs/development/tools/zls/deps_0_16.nix | 27 +++++++++++++++++++
 2 files changed, 54 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/tools/zls/deps_0_16.nix

diff --git a/pkgs/development/tools/zls/default.nix b/pkgs/development/tools/zls/default.nix
index 9e6e2b4eb207..01ef1c709b6d 100644
--- a/pkgs/development/tools/zls/default.nix
+++ b/pkgs/development/tools/zls/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   zig_0_14,
   zig_0_15,
+  zig_0_16,
   fetchFromGitHub,
   callPackage,
 }:
@@ -11,6 +12,13 @@ let
   common = finalAttrs: _: {
     pname = "zls";
 
+    strictDeps = true;
+
+    zigBuildFlags = [
+      "--system"
+      "${finalAttrs.deps}"
+    ];
+
     meta = {
       description = "Zig LSP implementation + Zig Language Server";
       mainProgram = "zls";
@@ -38,11 +46,9 @@ lib.mapAttrs (_: extension: stdenv.mkDerivation (lib.extends common extension))
       hash = "sha256-A5Mn+mfIefOsX+eNBRHrDVkqFDVrD3iXDNsUL4TPhKo=";
     };
 
-    nativeBuildInputs = [ zig_0_14 ];
+    deps = callPackage ./deps_0_14.nix { };
 
-    postConfigure = ''
-      ln -s ${callPackage ./deps_0_14.nix { }} $ZIG_GLOBAL_CACHE_DIR/p
-    '';
+    nativeBuildInputs = [ zig_0_14 ];
   };
 
   zls_0_15 = finalAttrs: {
@@ -56,10 +62,24 @@ lib.mapAttrs (_: extension: stdenv.mkDerivation (lib.extends common extension))
       hash = "sha256-6IkRtQkn+qUHDz00QvCV/rb2yuF6xWEXug41CD8LLw8=";
     };
 
+    deps = callPackage ./deps_0_15.nix { };
+
     nativeBuildInputs = [ zig_0_15 ];
+  };
+
+  zls_0_16 = finalAttrs: {
+    version = "0.16.0";
+
+    src = fetchFromGitHub {
+      owner = "zigtools";
+      repo = "zls";
+      tag = finalAttrs.version;
+      fetchSubmodules = true;
+      hash = "sha256-k0xWObsw9K12BKfK+UB5TieWDFEFfBQhN1X1NO35fWk=";
+    };
+
+    deps = callPackage ./deps_0_16.nix { };
 
-    postConfigure = ''
-      ln -s ${callPackage ./deps_0_15.nix { }} $ZIG_GLOBAL_CACHE_DIR/p
-    '';
+    nativeBuildInputs = [ zig_0_16 ];
   };
 }
diff --git a/pkgs/development/tools/zls/deps_0_16.nix b/pkgs/development/tools/zls/deps_0_16.nix
new file mode 100644
index 000000000000..bfde4c321a59
--- /dev/null
+++ b/pkgs/development/tools/zls/deps_0_16.nix
@@ -0,0 +1,27 @@
+{
+  linkFarm,
+  fetchzip,
+}:
+linkFarm "zig-packages" [
+  {
+    name = "known_folders-0.0.0-Fy-PJk3KAACzUg2us_0JvQQmod1ZA8jBt7MuoKCihq88";
+    path = fetchzip {
+      url = "https://github.com/ziglibs/known-folders/archive/d6d03830968cca6b7b9f24fd97ee348346a6905d.tar.gz";
+      hash = "sha256-8LlAnEwuoeQuN9V5nUuh2UwXRhS5KOwDkpm6yuOfClk=";
+    };
+  }
+  {
+    name = "diffz-0.0.1-G2tlISzNAQCldmOcINavGmF1zdt20NFPXeM8d07jp_68";
+    path = fetchzip {
+      url = "https://github.com/ziglibs/diffz/archive/b39fe07e7fdbcf56e43ba2890b9f484f16969f90.tar.gz";
+      hash = "sha256-mmgaOXFpoBYMsNdVkoFa7wJKkiXtzXIbSxRUgWLdVUc=";
+    };
+  }
+  {
+    name = "lsp_kit-0.1.0-bi_PL3IyDACfp1xdTnkiOHEok2YpPCCCJHuuOcNzjl1D";
+    path = fetchzip {
+      url = "https://github.com/zigtools/lsp-kit/archive/b886a2b0d5cee85ecbcc3089b863f7517cc9ff7f.tar.gz";
+      hash = "sha256-367wPydvnpl9RYlTrXwk4bZ/ui9DbYjeY/VDYs7ZJRs=";
+    };
+  }
+]
