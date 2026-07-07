From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scx.cscheds: move EXPECTED_SCHEDULERS into env
Date: Tue, 07 Jul 2026 13:14:33 +0000
Message-ID: <539267.patch.303f1e6e5344@nixpkgs.nixlore.dev>
In-Reply-To: <539267@nixpkgs.nixlore.dev>
References: <539267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539267/commits/303f1e6e53449e2a8438fa40fc21ad46c9fb941f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/scx/scx_cscheds.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/scx/scx_cscheds.nix b/pkgs/os-specific/linux/scx/scx_cscheds.nix
index b23d424d0070..8697f669b89d 100644
--- a/pkgs/os-specific/linux/scx/scx_cscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_cscheds.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   fetchFromGitHub,
   llvmPackages,
   libbpf,
@@ -49,7 +50,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   ];
 
   __structuredAttrs = true;
-  EXPECTED_SCHEDULERS = finalAttrs.passthru.schedulers;
+  env.EXPECTED_SCHEDULERS = lib.concatStringsSep " " finalAttrs.passthru.schedulers;
 
   doInstallCheck = true;
   installCheckPhase = ''
