From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] smeagol: de-vendor libgit2, libz, zstd
Date: Wed, 07 Oct 2026 10:29:26 +0000
Message-ID: <571265.patch.790e45cbb872@nixpkgs.nixlore.dev>
In-Reply-To: <571265@nixpkgs.nixlore.dev>
References: <571265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571265/commits/790e45cbb872477cc19c906e510f23bc4933c09f
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smeagol/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/sm/smeagol/package.nix b/pkgs/by-name/sm/smeagol/package.nix
index e8c93e73ad73..f3bae3886153 100644
--- a/pkgs/by-name/sm/smeagol/package.nix
+++ b/pkgs/by-name/sm/smeagol/package.nix
@@ -2,6 +2,10 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  libgit2,
+  libz,
+  zstd,
   versionCheckHook,
   nix-update-script,
 }:
@@ -19,6 +23,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-cd8PotJPNdwpXKpuHbMQ4aJeNewDhyRvctAHimVdLS8=";
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgit2
+    libz
+    zstd
+  ];
+
+  env = {
+    LIBGIT2_NO_VENDOR = "1";
+    LIBZ_SYS_STATIC = "0";
+    ZSTD_SYS_USE_PKG_CONFIG = "1";
+  };
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
