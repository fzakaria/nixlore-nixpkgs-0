From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kata-runtime: refresh all kata-images hashes from the update script
Date: Sun, 20 Sep 2026 16:09:25 +0000
Message-ID: <565277.patch.586a715af4c3@nixpkgs.nixlore.dev>
In-Reply-To: <565277@nixpkgs.nixlore.dev>
References: <565277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565277/commits/586a715af4c3eb6d5758574af5cc616ee1487e7c
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kata-images hashes live in a sibling file that the nixpkgs-update
rewriters never touch, so after a version bump the fixed-output
derivation kept the previous hash and kata-runtime failed to build at the
dependency with "build log of 'kata-runtime' is not available".

kata-images.nix now exposes one derivation per supported architecture and
package.nix wires each variant into passthru as a subpackage. This lets
nix-update refresh the image hashes for every architecture in a single
run, on any builder: every derivation is instantiated with the host
stdenv and only the asset URL and hash differ, so the x86_64 bot can
compute and build the aarch64 image as well.
---
 pkgs/by-name/ka/kata-runtime/kata-images.nix | 78 ++++++++++----------
 pkgs/by-name/ka/kata-runtime/package.nix     | 20 ++++-
 2 files changed, 58 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/ka/kata-runtime/kata-images.nix b/pkgs/by-name/ka/kata-runtime/kata-images.nix
index ed6da675716a..15f09b7c4edb 100644
--- a/pkgs/by-name/ka/kata-runtime/kata-images.nix
+++ b/pkgs/by-name/ka/kata-runtime/kata-images.nix
@@ -2,50 +2,50 @@
 {
   fetchzip,
   lib,
-  stdenv,
   version,
   zstd,
 }:
 
 let
-  imageSuffix =
-    {
-      "x86_64-linux" = "amd64";
-      "aarch64-linux" = "arm64";
-    }
-    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  imageHash =
-    {
-      "x86_64-linux" = "sha256-ea4/6xjuoiqFebGF+NegGa4B+3Imf/4uULfQbJxqKtc=";
-      "aarch64-linux" = "sha256-cPx6uHXyMZ0x56dLUKx91FjhgkJaYW0nUtLrnfHz0as=";
-    }
-    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+  # Each entry maps a supported system to the release asset suffix for that
+  # architecture. The assets are architecture-specific, but every derivation
+  # below is instantiated with the host stdenv - only the URL and hash differ.
+  # That way a single `nix-update` run on any builder can refresh all of them.
+  images = {
+    x86_64-linux = {
+      suffix = "amd64";
+      hash = "sha256-ea4/6xjuoiqFebGF+NegGa4B+3Imf/4uULfQbJxqKtc=";
+    };
+    aarch64-linux = {
+      suffix = "arm64";
+      hash = "sha256-cPx6uHXyMZ0x56dLUKx91FjhgkJaYW0nUtLrnfHz0as=";
+    };
+  };
 
-in
-fetchzip {
-  name = "kata-images-${version}";
-  url = "https://github.com/kata-containers/kata-containers/releases/download/${version}/kata-static-${version}-${imageSuffix}.tar.zst";
-  hash = imageHash;
-  nativeBuildInputs = [ zstd ];
+  mkKataImages =
+    { suffix, hash }:
+    fetchzip {
+      name = "kata-images-${version}";
+      url = "https://github.com/kata-containers/kata-containers/releases/download/${version}/kata-static-${version}-${suffix}.tar.zst";
+      inherit hash;
+      nativeBuildInputs = [ zstd ];
 
-  postFetch = ''
-    mv $out/kata/share/kata-containers kata-containers
-    rm -r $out
-    mkdir -p $out/share
-    mv kata-containers $out/share/kata-containers
-  '';
+      postFetch = ''
+        mv $out/kata/share/kata-containers kata-containers
+        rm -r $out
+        mkdir -p $out/share
+        mv kata-containers $out/share/kata-containers
+      '';
 
-  meta = {
-    description = "Lightweight Virtual Machines like containers that provide the workload isolation and security of VMs";
-    homepage = "https://github.com/kata-containers/kata-containers";
-    changelog = "https://github.com/kata-containers/kata-containers/releases/tag/${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ thomasjm ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-}
+      meta = {
+        description = "Lightweight Virtual Machines like containers that provide the workload isolation and security of VMs";
+        homepage = "https://github.com/kata-containers/kata-containers";
+        changelog = "https://github.com/kata-containers/kata-containers/releases/tag/${version}";
+        license = lib.licenses.asl20;
+        maintainers = with lib.maintainers; [ thomasjm ];
+        platforms = lib.attrNames images;
+        sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+      };
+    };
+in
+lib.mapAttrs (_: mkKataImages) images
diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
index dd35df110302..1fe8c0d3c6c0 100644
--- a/pkgs/by-name/ka/kata-runtime/package.nix
+++ b/pkgs/by-name/ka/kata-runtime/package.nix
@@ -4,6 +4,7 @@
   callPackage,
   fetchFromGitHub,
   lib,
+  nix-update-script,
   qemu_kvm,
   stdenv,
   virtiofsd,
@@ -13,7 +14,11 @@
 let
   version = "3.32.0";
 
-  kata-images = callPackage ./kata-images.nix { inherit version; };
+  kata-images-all = callPackage ./kata-images.nix { inherit version; };
+
+  kata-images =
+    kata-images-all.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
   qemuSystemBinary =
     {
@@ -74,6 +79,19 @@ buildGoModule rec {
 
   passthru = {
     inherit kata-images;
+
+    # The kata-images hashes live in a separate file that the generic
+    # rewriters do not touch. Expose every architecture variant as a
+    # subpackage so a single `nix-update --subpackage` run refreshes all of
+    # them, regardless of the builder's architecture.
+    kata-images-aarch64-linux = kata-images-all.aarch64-linux;
+    kata-images-x86_64-linux = kata-images-all.x86_64-linux;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage=kata-images-aarch64-linux"
+        "--subpackage=kata-images-x86_64-linux"
+      ];
+    };
   };
 
   meta = {
