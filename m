From: "rebiz" <1296550727652610189+rebizzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ananicy-cpp: fix missing <cstring> and <cstdint> headers for glibc 2.42
Date: Thu, 13 Aug 2026 08:40:38 +0000
Message-ID: <552211.patch.2dc063cf76e6@nixpkgs.nixlore.dev>
In-Reply-To: <552211@nixpkgs.nixlore.dev>
References: <552211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552211/commits/2dc063cf76e6d3920c968737a7f95dc9e1c1ff28
X-GitHub-Login: rebizzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glibc 2.42 tightened implicit header dependencies. Multiple source files use std:: types/functions that require explicit header includes which were previously pulled in transitively.

Fetches patch from upstream MR (ananicy-cpp!43).
---
 pkgs/by-name/an/ananicy-cpp/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/an/ananicy-cpp/package.nix b/pkgs/by-name/an/ananicy-cpp/package.nix
index d9459897ecbd..4d0d9b9aa8eb 100644
--- a/pkgs/by-name/an/ananicy-cpp/package.nix
+++ b/pkgs/by-name/an/ananicy-cpp/package.nix
@@ -2,6 +2,7 @@
   lib,
   clangStdenv,
   fetchFromGitLab,
+  fetchpatch,
   cmake,
   pkg-config,
   spdlog,
@@ -29,6 +30,11 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./match-wrappers.patch
+    (fetchpatch {
+      name = "fix-cstring-include.patch";
+      url = "https://gitlab.com/ananicy-cpp/ananicy-cpp/-/merge_requests/43.diff";
+      hash = "sha256-drBUVh+N3KedJttzQIIA1s+38ngK9BgZFOdpxqBWV0E=";
+    })
   ];
 
   strictDeps = true;
