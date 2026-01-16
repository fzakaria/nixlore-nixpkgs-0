From: "Paul TREHIOU" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tensoflow: mark as broken if no AVX2 support
Date: Fri, 16 Jan 2026 09:40:55 +0000
Message-ID: <480645.patch.d15c2cde5e2c@nixpkgs.nixlore.dev>
In-Reply-To: <480645@nixpkgs.nixlore.dev>
References: <480645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480645/commits/d15c2cde5e2c7477226b7296f83c6998ef1aed71
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This leads to a core dump if trying to import libtensorflow. Programs depending on libtensorflow will also crash with a core-dump without printing any message (photoprism).
---
 pkgs/development/python-modules/tensorflow/bin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index f15160a2c31c..1bdd73fa1dfa 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -234,6 +234,6 @@ buildPythonPackage rec {
     maintainers = [ ];
     badPlatforms = [ "x86_64-darwin" ];
     # unsupported combination
-    broken = stdenv.hostPlatform.isDarwin && cudaSupport;
+    broken = stdenv.hostPlatform.isDarwin && cudaSupport || !stdenv.hostPlatform.avx2Support;
   };
 }
