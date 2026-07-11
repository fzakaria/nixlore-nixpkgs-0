From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iamb: fix darwin build
Date: Sat, 11 Jul 2026 14:48:41 +0000
Message-ID: <540772.patch.8f575ecf1491@nixpkgs.nixlore.dev>
In-Reply-To: <540772@nixpkgs.nixlore.dev>
References: <540772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540772/commits/8f575ecf14910e22d1bf6a41c3ad1b6c8af27533
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ia/iamb/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ia/iamb/package.nix b/pkgs/by-name/ia/iamb/package.nix
index 8a15554b29cf..59f21eb62b36 100644
--- a/pkgs/by-name/ia/iamb/package.nix
+++ b/pkgs/by-name/ia/iamb/package.nix
@@ -6,6 +6,8 @@
   writableTmpDirAsHomeHook,
   versionCheckHook,
   nix-update-script,
+  llvmPackages,
+  stdenv,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -27,8 +29,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # TODO: Remove once #536365 reaches this branch
+    llvmPackages.lld
   ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # TODO: Remove once #536365 reaches this branch
+    NIX_CFLAGS_LINK = "-fuse-ld=lld";
+  };
+
   postInstall = ''
     installManPage $src/docs/iamb.{1,5}
     install -D $src/docs/iamb.svg -t $out/share/icons/hicolor/scalable/apps
