From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] docker-machine-kvm2: remove obsolete package
Date: Sun, 01 Feb 2026 07:40:14 +0000
Message-ID: <485860.patch.743a696c2d61@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/743a696c2d610f5b3f671c9df3a143fbdd4f9ac3
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

minikube 1.38.0 internalized the KVM driver (kubernetes/minikube#21625).
The external docker-machine-driver-kvm2 binary is no longer needed.
Users should use `minikube start -d kvm` directly.
---
 .../cluster/docker-machine/kvm2.nix           | 42 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 2 files changed, 44 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/docker-machine/kvm2.nix

diff --git a/pkgs/applications/networking/cluster/docker-machine/kvm2.nix b/pkgs/applications/networking/cluster/docker-machine/kvm2.nix
deleted file mode 100644
index 94b134ce487b..000000000000
--- a/pkgs/applications/networking/cluster/docker-machine/kvm2.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  minikube,
-}:
-
-buildGoModule rec {
-  inherit (minikube)
-    version
-    src
-    nativeBuildInputs
-    buildInputs
-    vendorHash
-    doCheck
-    ;
-
-  pname = "docker-machine-kvm2";
-
-  postPatch = minikube.postPatch + ''
-    sed -i '/GOARCH=$*/d' Makefile
-  '';
-
-  buildPhase = ''
-    make docker-machine-driver-kvm2 COMMIT=${src.rev}
-  '';
-
-  installPhase = ''
-    install out/docker-machine-driver-kvm2 -Dt $out/bin
-  '';
-
-  meta = {
-    homepage = "https://minikube.sigs.k8s.io/docs/drivers/kvm2";
-    description = "KVM2 driver for docker-machine";
-    mainProgram = "docker-machine-driver-kvm2";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      tadfisher
-      atkinschang
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8414680b667c..4cd97083d697 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9976,8 +9976,6 @@ with pkgs;
   docker-machine-hyperkit =
     callPackage ../applications/networking/cluster/docker-machine/hyperkit.nix
       { };
-  docker-machine-kvm2 = callPackage ../applications/networking/cluster/docker-machine/kvm2.nix { };
-
   docker-buildx = callPackage ../applications/virtualization/docker/buildx.nix { };
   docker-compose = callPackage ../applications/virtualization/docker/compose.nix { };
   docker-sbom = callPackage ../applications/virtualization/docker/sbom.nix { };
