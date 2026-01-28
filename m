From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.torch: backport patch fixing UB in CPUBLAS
Date: Wed, 28 Jan 2026 22:13:23 +0000
Message-ID: <484881.patch.6929bd906ab3@nixpkgs.nixlore.dev>
In-Reply-To: <484881@nixpkgs.nixlore.dev>
References: <484881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484881/commits/6929bd906ab397b31bc47460907226d36c99d23d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pytorch/pytorch/pull/175315/changes
---
 pkgs/development/python-modules/torch/source/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 3c93cd791ea2..f16d1cb2cc82 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitLab,
   git-unroll,
   buildPythonPackage,
+  fetchpatch,
   python,
   runCommand,
   writeShellScript,
@@ -304,6 +305,14 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
 
   patches = [
     ./clang19-template-warning.patch
+    # [CPUBLAS] Fix UB: use vector::resize() instead of reserve() before operator[] access
+    # Merged in https://github.com/pytorch/pytorch/pull/175315
+    # TODO: drop at the next release
+    (fetchpatch {
+      name = "fix-ub-in-cpublas";
+      url = "https://github.com/pytorch/pytorch/commit/f08aafa9e82c5ae142b97dbfcac1ebd5d9ca7fde.patch";
+      hash = "sha256-J9QNKDWytA0nBpKr5q4kVnufyMEJHev0mfmyQCxog/w=";
+    })
   ]
   ++ lib.optionals cudaSupport [
     ./fix-cmake-cuda-toolkit.patch
