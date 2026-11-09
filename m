From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxmox-backup-client: use systemd zstd
Date: Mon, 09 Nov 2026 21:30:21 +0000
Message-ID: <585707.patch.c0f051b9fa0e@nixpkgs.nixlore.dev>
In-Reply-To: <585707@nixpkgs.nixlore.dev>
References: <585707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585707/commits/c0f051b9fa0eaf4a5376cb2ebc229f9ffd2f654f
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxmox-backup-client/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pr/proxmox-backup-client/package.nix b/pkgs/by-name/pr/proxmox-backup-client/package.nix
index 9b07287b2e0c..d36199f7ee0e 100644
--- a/pkgs/by-name/pr/proxmox-backup-client/package.nix
+++ b/pkgs/by-name/pr/proxmox-backup-client/package.nix
@@ -10,6 +10,8 @@
   sphinx,
   stdenv,
   versionCheckHook,
+  pkg-config,
+  zstd,
 }:
 
 let
@@ -134,12 +136,14 @@ rustPlatform.buildRustPackage {
     rustPlatform.bindgenHook
     installShellFiles
     sphinx
+    pkg-config
   ];
 
   buildInputs = [
     openssl
     fuse3
     acl
+    zstd
   ];
 
   doInstallCheck = true;
