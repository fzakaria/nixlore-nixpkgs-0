From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.flax: fetch patch to fix jax 0.8.0 compatibility
Date: Thu, 16 Oct 2025 12:02:24 +0000
Message-ID: <452567.patch.9bd594f949af@nixpkgs.nixlore.dev>
In-Reply-To: <452567@nixpkgs.nixlore.dev>
References: <452567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452567/commits/9bd594f949af36978f9b4d387be9f05dce4c5132
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flax/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
index bab2e95c9a71..5def21410d92 100644
--- a/pkgs/development/python-modules/flax/default.nix
+++ b/pkgs/development/python-modules/flax/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -48,6 +49,17 @@ buildPythonPackage rec {
     hash = "sha256-ioMj8+TuOFX3t9p3oVaywaOQPFBgvNcy7b/2WX/yvXA=";
   };
 
+  patches = [
+    # Fixes TypeError: shard_map() got an unexpected keyword argument 'auto'
+    # TODO: remove when updating to the next release
+    # https://github.com/google/flax/pull/5020
+    (fetchpatch {
+      name = "jax-0.8.0-compat";
+      url = "https://github.com/google/flax/commit/5bf9b35ff03130f440a93a812fd8b47ec6a49add.patch";
+      hash = "sha256-KYpa1wDQMt77XIDGQEg/VuU/OPPNp2enGSA986TZSLQ=";
+    })
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
