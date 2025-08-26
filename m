From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jaxlib: fix eval, infinate recursion
Date: Tue, 26 Aug 2025 10:00:50 +0000
Message-ID: <437069.patch.e4f6313e8545@nixpkgs.nixlore.dev>
In-Reply-To: <437069@nixpkgs.nixlore.dev>
References: <437069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437069/commits/e4f6313e8545b459ae5a7dec3ca9881e3198cbe7
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jaxlib/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
index 429dce1b4594..6182440701b0 100644
--- a/pkgs/development/python-modules/jaxlib/default.nix
+++ b/pkgs/development/python-modules/jaxlib/default.nix
@@ -6,8 +6,7 @@
   # Build-time dependencies:
   addDriverRunpath,
   autoAddDriverRunpath,
-  #bazel_6,
-  bazel,
+  bazel_7,
   binutils,
   buildBazelPackage,
   buildPythonPackage,
@@ -226,7 +225,7 @@ let
 
     # See https://github.com/google/jax/blob/main/.bazelversion for the latest.
     #bazel = bazel_6;
-    bazel = bazel;
+    bazel = bazel_7;
 
     src = fetchFromGitHub {
       owner = "google";
