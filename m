From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cloud-hypervisor: Add versionCheckHook
Date: Mon, 24 Nov 2025 16:31:45 +0000
Message-ID: <464622.patch.6f3ba1c3ad5a@nixpkgs.nixlore.dev>
In-Reply-To: <464622@nixpkgs.nixlore.dev>
References: <464622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464622/commits/6f3ba1c3ad5a2f7e05e09ed7fa089e5321b584d8
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloud-hypervisor/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
index 61934b2a2bb4..d1a36835f376 100644
--- a/pkgs/by-name/cl/cloud-hypervisor/package.nix
+++ b/pkgs/by-name/cl/cloud-hypervisor/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   dtc,
   openssl,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -41,6 +42,11 @@ rustPlatform.buildRustPackage rec {
     "vmm" # /dev/kvm
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://github.com/cloud-hypervisor/cloud-hypervisor";
     description = "Open source Virtual Machine Monitor (VMM) that runs on top of KVM";
