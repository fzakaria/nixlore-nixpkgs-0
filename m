From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vllm: fix build
Date: Wed, 11 Nov 2026 22:49:01 +0000
Message-ID: <586953.patch.893b26f08936@nixpkgs.nixlore.dev>
In-Reply-To: <586953@nixpkgs.nixlore.dev>
References: <586953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586953/commits/893b26f089365cdbb1edd3d60605f3281355454a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vllm/default.nix | 4 ++++
 pkgs/top-level/python-packages.nix               | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index b10b512105df..01768d02a3c7 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -28,7 +28,9 @@
   setuptools-rust,
 
   # buildInputs
+  oniguruma,
   onednn,
+  zstd,
   numactl,
   llvmPackages,
 
@@ -486,7 +488,9 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   ];
 
   buildInputs = [
+    oniguruma
     openssl
+    zstd
   ]
   ++ lib.optionals cpuSupport [
     onednn
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b1c62cab7868..c4f5360cbb92 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22578,7 +22578,7 @@ self: super: with self; {
     inherit (pkgs) protobuf;
   };
 
-  vllm = callPackage ../development/python-modules/vllm { };
+  vllm = callPackage ../development/python-modules/vllm { inherit (pkgs) zstd; };
 
   vllm-tt-plugin = callPackage ../development/python-modules/vllm-tt-plugin { };
 
