From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] julia: support knownVulnerabilities and extraMeta in generic builders
Date: Tue, 27 Oct 2026 07:41:26 +0000
Message-ID: <579571.patch.67518f70b4b2@nixpkgs.nixlore.dev>
In-Reply-To: <579571@nixpkgs.nixlore.dev>
References: <579571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579571/commits/67518f70b4b2ef072babb0b8172c22886a3d2279
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add optional knownVulnerabilities and extraMeta parameters to generic.nix
and generic-bin.nix so that vulnerable, end-of-life, or deprecated Julia
releases can be marked with knownVulnerabilities or meta.problems.

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 pkgs/development/compilers/julia/generic-bin.nix | 6 +++++-
 pkgs/development/compilers/julia/generic.nix     | 6 +++++-
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/julia/generic-bin.nix b/pkgs/development/compilers/julia/generic-bin.nix
index 5b2f3358c7b9..846958749ce0 100644
--- a/pkgs/development/compilers/julia/generic-bin.nix
+++ b/pkgs/development/compilers/julia/generic-bin.nix
@@ -2,6 +2,8 @@
   version,
   sha256,
   patches ? [ ],
+  knownVulnerabilities ? [ ],
+  extraMeta ? { },
 }:
 
 {
@@ -143,6 +145,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
+    inherit knownVulnerabilities;
     description = "High-level, high-performance, dynamic language for technical computing";
     homepage = "https://julialang.org";
     # Bundled and linked with various GPL code, although Julia itself is MIT.
@@ -159,5 +162,6 @@ stdenv.mkDerivation {
       "aarch64-darwin"
     ];
     mainProgram = "julia";
-  };
+  }
+  // extraMeta;
 }
diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 38de79e52f49..ba50e0f70de0 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -2,6 +2,8 @@
   version,
   hash,
   patches ? [ ],
+  knownVulnerabilities ? [ ],
+  extraMeta ? { },
 }:
 
 {
@@ -194,6 +196,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = {
+    inherit knownVulnerabilities;
     description = "High-level performance-oriented dynamical language for technical computing";
     mainProgram = "julia";
     homepage = "https://julialang.org/";
@@ -209,5 +212,6 @@ stdenv.mkDerivation rec {
       "aarch64-linux"
       "aarch64-darwin"
     ];
-  };
+  }
+  // extraMeta;
 }
