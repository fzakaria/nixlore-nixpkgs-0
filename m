From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/28] boost: respect runtime family and disabled MPI libraries
Date: Fri, 24 Jul 2026 02:02:36 +0000
Message-ID: <545092.patch.1de7ffd38c25@nixpkgs.nixlore.dev>
In-Reply-To: <545092@nixpkgs.nixlore.dev>
References: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092/commits/1de7ffd38c256569b7e0da062e2b8e3863c121fb
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recognize LLVM libc++ explicitly and omit MPI and graph_parallel when MPI support is disabled.

Assisted-by: Codex
---
 pkgs/development/libraries/boost/generic.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index b33d31a5f3d4..423b88962cbf 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -94,7 +94,7 @@ let
         # with libc++. For all other standard library implementations, i.e.
         # libstdc++, we must acknowledge this or stacktrace refuses to compile.
         # Issue upstream: https://github.com/boostorg/stacktrace/issues/163
-        if (stdenv.cc.libcxx != null) then
+        if (stdenv.cc.libcxx.isLLVM or false) then
           "boost.stacktrace.from_exception=off"
         else
           "define=BOOST_STACKTRACE_LIBCXX_RUNTIME_MAY_CAUSE_MEMORY_LEAK"
@@ -149,6 +149,10 @@ let
     ++ lib.optional (variant == "release") "debug-symbols=off"
     ++ lib.optional (toolset != null) "toolset=${toolset}"
     ++ lib.optional (!enablePython) "--without-python"
+    ++ lib.optionals (!useMpi) [
+      "--without-mpi"
+      "--without-graph_parallel"
+    ]
     ++ lib.optional needUserConfig "--user-config=user-config.jam"
     ++ lib.optional (stdenv.buildPlatform.isDarwin && stdenv.hostPlatform.isLinux) "pch=off"
     ++ lib.optionals stdenv.hostPlatform.isMinGW [
