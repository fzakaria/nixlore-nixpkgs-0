From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] delta: Add versionCheckHook
Date: Mon, 24 Nov 2025 16:45:35 +0000
Message-ID: <464625.patch.a17a0516e936@nixpkgs.nixlore.dev>
In-Reply-To: <464625@nixpkgs.nixlore.dev>
References: <464625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464625/commits/a17a0516e936d32d6f13c0cb7ccf1d6d3f43d949
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/delta/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/de/delta/package.nix b/pkgs/by-name/de/delta/package.nix
index 728d4b29f6fa..64fc8e7a5296 100644
--- a/pkgs/by-name/de/delta/package.nix
+++ b/pkgs/by-name/de/delta/package.nix
@@ -8,6 +8,7 @@
   stdenv,
   git,
   zlib,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -57,6 +58,11 @@ rustPlatform.buildRustPackage rec {
     "--skip=test_diff_real_files"
   ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://github.com/dandavison/delta";
     description = "Syntax-highlighting pager for git";
