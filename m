From: "Fijxu" <fijxu@nadeko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal: add crystal 1_22
Date: Sun, 18 Oct 2026 00:20:34 +0000
Message-ID: <575447.patch.ea44ae0cea0d@nixpkgs.nixlore.dev>
In-Reply-To: <575447@nixpkgs.nixlore.dev>
References: <575447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575447/commits/ea44ae0cea0d19208d2208d472e9638913ceb25c
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crystal 1.22.0 introduced support for LLMV 23, so using it should be
fine

Changelog: https://github.com/crystal-lang/crystal/releases/tag/1.22.0

chore: build the newest crystal version using the previous version of the compiler
---
 pkgs/development/compilers/crystal/default.nix | 11 ++++++++++-
 pkgs/top-level/all-packages.nix                |  1 +
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 05a29b64e4ad..8dc76c0453b8 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -20,6 +20,7 @@
   llvmPackages_20,
   llvmPackages_21,
   llvmPackages_22,
+  llvmPackages_23,
   makeWrapper,
   openssl,
   pcre2,
@@ -366,5 +367,13 @@ rec {
     doCheck = false;
   };
 
-  crystal = crystal_1_21;
+  crystal_1_22 = generic {
+    version = "1.22.3";
+    sha256 = "sha256-UvuuJ18FZm7PGJ0mLskdrOxgRnlVDSl/QL5rQTu7Guc=";
+    binary = crystal_1_21;
+    llvmPackages = llvmPackages_23;
+    doCheck = false;
+  };
+
+  crystal = crystal_1_22;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8dacf9501ba6..58924b8a03f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2903,6 +2903,7 @@ with pkgs;
     crystal_1_19
     crystal_1_20
     crystal_1_21
+    crystal_1_22
     crystal
     ;
 
