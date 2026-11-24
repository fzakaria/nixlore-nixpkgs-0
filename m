From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perf: Enable BPF skeletons
Date: Tue, 24 Nov 2026 07:56:13 +0000
Message-ID: <592465.patch.cc2169777da6@nixpkgs.nixlore.dev>
In-Reply-To: <592465@nixpkgs.nixlore.dev>
References: <592465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592465/commits/cc2169777da6339ccab7a9aca3a6af25a62a119e
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide clang and some headers so that eBPF progams and skeletons can be
built. This enables more features in perf, such as off-cpu profiling.
---
 pkgs/by-name/pe/perf/package.nix | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pe/perf/package.nix b/pkgs/by-name/pe/perf/package.nix
index 52ecffffed34..c6f21ef14a50 100644
--- a/pkgs/by-name/pe/perf/package.nix
+++ b/pkgs/by-name/pe/perf/package.nix
@@ -33,6 +33,8 @@
   withLibcap ? true,
   libcap,
   withPython ? true,
+  withBpf ? true,
+  linuxHeaders,
   buildPackages,
 }:
 let
@@ -59,7 +61,10 @@ stdenv.mkDerivation {
 
   strictDeps = true;
 
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+  ]
+  ++ lib.optional withBpf buildPackages.llvmPackages.clang-unwrapped;
 
   postPatch = ''
     # Linux scripts
@@ -131,12 +136,17 @@ stdenv.mkDerivation {
     python3.pkgs.setuptools
   ];
 
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=cpp"
-    "-Wno-error=bool-compare"
-    "-Wno-error=deprecated-declarations"
-    "-Wno-error=stringop-truncation"
-  ];
+  env = {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-error=cpp"
+      "-Wno-error=bool-compare"
+      "-Wno-error=deprecated-declarations"
+      "-Wno-error=stringop-truncation"
+    ];
+  }
+  // lib.optionalAttrs withBpf {
+    EXTRA_BPF_FLAGS = "-I${linuxHeaders}/include";
+  };
 
   doCheck = false; # requires "sparse"
 
