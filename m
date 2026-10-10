From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] kata-runtime: 3.32.0 -> 4.2.0, switch to rust runtime
Date: Sat, 10 Oct 2026 14:03:00 +0000
Message-ID: <572500.patch.5e8dc2599a00@nixpkgs.nixlore.dev>
In-Reply-To: <572500@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500/commits/5e8dc2599a00fc713d4141e8a95e839f9e1c722b
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 4.0.0 upstream defaults to runtime-rs and the Go runtime is deprecated.
---
 pkgs/by-name/ka/kata-runtime/kata-images.nix |  4 +-
 pkgs/by-name/ka/kata-runtime/package.nix     | 50 +++++++++++++-------
 2 files changed, 35 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ka/kata-runtime/kata-images.nix b/pkgs/by-name/ka/kata-runtime/kata-images.nix
index 70a02f5140ea..e87a0a300d06 100644
--- a/pkgs/by-name/ka/kata-runtime/kata-images.nix
+++ b/pkgs/by-name/ka/kata-runtime/kata-images.nix
@@ -10,11 +10,11 @@ let
   images = {
     x86_64-linux = {
       suffix = "amd64";
-      hash = "sha256-ea4/6xjuoiqFebGF+NegGa4B+3Imf/4uULfQbJxqKtc=";
+      hash = "sha256-1VubfkSGdDelVp0hhPGbi83w2ZxZnuM80p3rBHTnZns=";
     };
     aarch64-linux = {
       suffix = "arm64";
-      hash = "sha256-cPx6uHXyMZ0x56dLUKx91FjhgkJaYW0nUtLrnfHz0as=";
+      hash = "sha256-g2UEIPGyizEZKoIlg+ZeUX6mZcb+E9qYpXyY/hsGq20=";
     };
   };
 
diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
index 04498d216120..da6d31189cff 100644
--- a/pkgs/by-name/ka/kata-runtime/package.nix
+++ b/pkgs/by-name/ka/kata-runtime/package.nix
@@ -1,18 +1,19 @@
 # Derived from https://github.com/colemickens/nixpkgs-kubernetes
 {
-  buildGoModule,
   callPackage,
   fetchFromGitHub,
   lib,
   nix-update-script,
+  pkg-config,
+  protobuf,
   qemu_kvm,
+  rustPlatform,
   stdenv,
   virtiofsd,
-  yq-go,
 }:
 
 let
-  version = "3.32.0";
+  version = "4.2.0";
 
   kata-images-all = callPackage ./kata-images.nix { inherit version; };
 
@@ -28,42 +29,57 @@ let
     ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
 in
-buildGoModule rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kata-runtime";
   inherit version;
 
-  # https://github.com/NixOS/nixpkgs/issues/25959
-  hardeningDisable = [ "fortify" ];
-
   src = fetchFromGitHub {
     owner = "kata-containers";
     repo = "kata-containers";
     rev = version;
-    hash = "sha256-dnbzjYDKeAp0wFQcO5VK71vkf7ubVK5Lh9R9jjuro28=";
+    hash = "sha256-afEm5lcXD4qC2Ezhx7wyZXD5pj4uLPoSnJrvFJL+7qU=";
   };
 
-  sourceRoot = "${src.name}/src/runtime";
+  # runtime-rs is a member of the Cargo workspace at the repository root,
+  # the Makefile is driven from its own subdirectory.
+  cargoHash = lib.fakeHash;
 
-  vendorHash = "sha256-HAWobIcqwHL7jgawpOk1ZNx6vG8NApF5Nn60eZ9Fc1c=";
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
+
+  # Cargo is invoked by the upstream Makefile
+  dontCargoBuild = true;
+  dontCargoInstall = true;
+  dontCargoCheck = true;
+
+  # https://github.com/NixOS/nixpkgs/issues/25959
+  hardeningDisable = [ "fortify" ];
 
   makeFlags = [
     "PREFIX=${placeholder "out"}"
-    "DEFAULT_HYPERVISOR=qemu"
-    "HYPERVISORS=qemu"
+    "BINDIR=${placeholder "out"}/bin"
+    "HYPERVISOR=qemu"
     "QEMUPATH=${qemu_kvm}/bin/${qemuSystemBinary}"
+    # OpenVMM is an Azure specific integration pulling in extra dependencies
+    "USE_OPENVMM=false"
   ];
 
+  preBuild = ''
+    cd src/runtime-rs
+  '';
+
   buildPhase = ''
     runHook preBuild
-    mkdir -p $TMPDIR/gopath/bin
-    ln -s ${yq-go}/bin/yq $TMPDIR/gopath/bin/yq
-    HOME=$TMPDIR GOPATH=$TMPDIR/gopath make ${toString makeFlags}
+    make ${toString finalAttrs.makeFlags}
     runHook postBuild
   '';
 
   installPhase = ''
     runHook preInstall
-    HOME=$TMPDIR GOPATH=$TMPDIR/gopath make ${toString makeFlags} install
+    make ${toString finalAttrs.makeFlags} install
+
     ln -s $out/bin/containerd-shim-kata-v2 $out/bin/containerd-shim-kata-qemu-v2
     ln -s $out/bin/containerd-shim-kata-v2 $out/bin/containerd-shim-kata-clh-v2
 
@@ -100,4 +116,4 @@ buildGoModule rec {
       "aarch64-linux"
     ];
   };
-}
+})
