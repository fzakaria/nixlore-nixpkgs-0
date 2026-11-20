From: "DDoSolitary" <DDoSolitary@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-hypervisor: add SEV-SNP support
Date: Fri, 20 Nov 2026 10:32:10 +0000
Message-ID: <590802.patch.723cd3487c2c@nixpkgs.nixlore.dev>
In-Reply-To: <590802@nixpkgs.nixlore.dev>
References: <590802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590802/commits/723cd3487c2c04e7d880233c245a4c27af254bfb
X-GitHub-Login: DDoSolitary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloud-hypervisor/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
index 4339f0917f51..d06a1fe2c6ba 100644
--- a/pkgs/by-name/cl/cloud-hypervisor/package.nix
+++ b/pkgs/by-name/cl/cloud-hypervisor/package.nix
@@ -8,6 +8,8 @@
   openssl,
   zstd,
   versionCheckHook,
+  fwCfgSupport ? stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64,
+  sevSnpSupport ? stdenv.hostPlatform.isx86_64,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -35,6 +37,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env.OPENSSL_NO_VENDOR = true;
   env.ZSTD_SYS_USE_PKG_CONFIG = true;
 
+  buildFeatures = lib.optional fwCfgSupport "fw_cfg" ++ lib.optional sevSnpSupport "sev_snp";
+
   cargoTestFlags = [
     "--workspace"
     "--exclude"
