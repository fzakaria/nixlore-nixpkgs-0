From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] crash: use `versionCheckHook`
Date: Mon, 06 Apr 2026 05:41:02 +0000
Message-ID: <507180.patch.9150f31b10a0@nixpkgs.nixlore.dev>
In-Reply-To: <507180@nixpkgs.nixlore.dev>
References: <507180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507180/commits/9150f31b10a0baea53c01655093bc3bcaae27801
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crash/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/cr/crash/package.nix b/pkgs/by-name/cr/crash/package.nix
index 1cb07808c5e7..05a652264bf7 100644
--- a/pkgs/by-name/cr/crash/package.nix
+++ b/pkgs/by-name/cr/crash/package.nix
@@ -26,6 +26,7 @@
   xz,
   zlib,
   zstd,
+  versionCheckHook,
   nix-update-script,
   nixosTests,
 }:
@@ -119,6 +120,12 @@ stdenv.mkDerivation (finalAttrs: {
     installManPage crash.8
   '';
 
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   passthru = {
     updateScript = nix-update-script { };
     tests.crash = nixosTests.crash;
