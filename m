From: "a.khasanshin" <a.khasanshin@cs.money>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] reference-update: stabilize envoy deps tarball
Date: Mon, 30 Mar 2026 13:39:59 +0000
Message-ID: <505002.patch.29bd0c0d5090@nixpkgs.nixlore.dev>
In-Reply-To: <505002@nixpkgs.nixlore.dev>
References: <505002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505002/commits/29bd0c0d50902f897f6213e5882fc287ecfd31ca
X-GitHub-Login: akhasanshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normalize the one-CPU Bazel configuration and drop the vendored repository cache so the Envoy deps fixed-output archive can be repinned from a stable result.

Made-with: Cursor
---
 pkgs/by-name/en/envoy/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
index a0c402fb1bf8..5d2ca4a955c7 100644
--- a/pkgs/by-name/en/envoy/package.nix
+++ b/pkgs/by-name/en/envoy/package.nix
@@ -49,7 +49,7 @@ let
       depsHash
     else
       {
-        x86_64-linux = "sha256-X77IM7D6dijR3jJp1QIHZUXc5Vko0jaQAOKx+EBW97Q=";
+        x86_64-linux = lib.fakeHash;
         aarch64-linux = "sha256-59sY+bpGsKMDthcj+jw00WhN+vsP5MOTXy0m8HJxebM=";
       }
       .${stdenv.system} or (throw "unsupported system ${stdenv.system}");
@@ -91,6 +91,7 @@ buildBazelPackage rec {
   postPatch = ''
     sed -i 's,#!/usr/bin/env python3,#!${python3}/bin/python,' bazel/foreign_cc/luajit.patch
     sed -i '/javabase=/d' .bazelrc
+    sed -i 's/HOST_CPUS-1/1/' .bazelrc
     sed -i '/"-Werror"/d' bazel/envoy_internal.bzl
 
     mkdir -p bazel/nix/
@@ -211,6 +212,11 @@ buildBazelPackage rec {
       done
       shopt -u nullglob
 
+      # Keep the extracted external workspaces, but drop the repository cache itself.
+      # Bazel's cache metadata is the most likely source of the drifting fixed-output hash.
+      rm -rf $bazelOut/external/repository_cache
+      mkdir -p $bazelOut/external/repository_cache
+
       # CMake 4.1 drops compatibility with <3.5; bump libevent's floor to avoid configure failure.
       sed -i 's/cmake_minimum_required(VERSION 3\\.1.2 FATAL_ERROR)/cmake_minimum_required(VERSION 3.5 FATAL_ERROR)/' \
         $bazelOut/external/com_github_libevent_libevent/CMakeLists.txt
