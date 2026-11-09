From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-providers.hashicorp_helm: fix build with Go 1.27
Date: Mon, 09 Nov 2026 16:42:10 +0000
Message-ID: <585568.patch.26175e2a84c1@nixpkgs.nixlore.dev>
In-Reply-To: <585568@nixpkgs.nixlore.dev>
References: <585568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585568/commits/26175e2a84c1f189dc7790e80cabc9ba132bb730
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 .../networking/cluster/terraform-providers/default.nix        | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index e5255a4ff3a1..f6806831c69d 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildGoModule,
+  buildGo126Module,
   fetchFromGitHub,
   fetchFromGitLab,
   callPackage,
@@ -107,6 +108,9 @@ let
     dmacvicar_libvirt = automated-providers.dmacvicar_libvirt.overrideAttrs (_: {
       propagatedBuildInputs = [ cdrtools ];
     });
+    hashicorp_helm = automated-providers.hashicorp_helm.override {
+      mkProviderGoModule = buildGo126Module;
+    };
     aminueza_minio = automated-providers.aminueza_minio.override { spdx = "AGPL-3.0-only"; };
     # proxyVendor is necessary because enabling CGO causes `go mod vendor` to include
     # platform-specific files leading to vendorHash varying across platforms.
