From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/78] rocmPackages.rocprof-trace-decoder: take comgr and runtime from scope
Date: Tue, 27 Oct 2026 04:27:15 +0000
Message-ID: <579527.patch.c6a4957dcc9b@nixpkgs.nixlore.dev>
In-Reply-To: <579527@nixpkgs.nixlore.dev>
References: <579527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579527/commits/c6a4957dcc9beecef95b81e7149d43939024cf5c
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took the top-level rocmPackages and used rocmPackages.rocm-comgr and
rocmPackages.rocm-runtime, so the per-arch scopes (rocmPackages.gfx906,
...) and any other instance of the scope built it against the default
set's libraries. Take them as scope arguments like every other package.
The default rocmPackages.rocprof-trace-decoder derivation is unchanged.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../rocm-modules/rocprof-trace-decoder/default.nix         | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/rocprof-trace-decoder/default.nix b/pkgs/development/rocm-modules/rocprof-trace-decoder/default.nix
index 3ab1bb644688..edc20bfa3397 100644
--- a/pkgs/development/rocm-modules/rocprof-trace-decoder/default.nix
+++ b/pkgs/development/rocm-modules/rocprof-trace-decoder/default.nix
@@ -2,7 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  rocmPackages,
+  rocm-comgr,
+  rocm-runtime,
   cmake,
   python3,
   nlohmann_json,
@@ -38,8 +39,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
 
   buildInputs = [
-    rocmPackages.rocm-comgr
-    rocmPackages.rocm-runtime
+    rocm-comgr
+    rocm-runtime
   ];
 
   cmakeFlags = [
