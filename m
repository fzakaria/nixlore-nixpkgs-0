From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-test-driver: only add kvm/apple-virt required feature when the test has nodes
Date: Mon, 18 May 2026 15:06:53 +0000
Message-ID: <521614.patch.84f4242cf417@nixpkgs.nixlore.dev>
In-Reply-To: <521614@nixpkgs.nixlore.dev>
References: <521614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521614/commits/84f4242cf4177e332b7dfe376cfcec0c5a585c30
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/run.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
index 71d4e46f6d4f..e3d3da9a6186 100644
--- a/nixos/lib/testing/run.nix
+++ b/nixos/lib/testing/run.nix
@@ -58,13 +58,13 @@ let
       };
       kvm = mkOption {
         type = types.bool;
-        default = isLinux;
+        default = isLinux && builtins.length (lib.attrNames nodes) > 0;
         defaultText = lib.literalMD "`true` if built to run on Linux.";
         description = "Whether Linux KVM virtualization is required when running this test. Can be disabled to allow emulated execution.";
       };
       apple-virt = mkOption {
         type = types.bool;
-        default = isDarwin;
+        default = isDarwin && builtins.length (lib.attrNames nodes) > 0;
         defaultText = lib.literalMD "`true` if built to run on Darwin.";
         description = "Whether Apple virtualization functionality is required for running this test.";
       };
