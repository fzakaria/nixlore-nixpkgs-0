From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] file: use versionCheckHook
Date: Sun, 20 Sep 2026 02:08:22 +0000
Message-ID: <565106.patch.93fd013de3bd@nixpkgs.nixlore.dev>
In-Reply-To: <565106@nixpkgs.nixlore.dev>
References: <565106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565106/commits/93fd013de3bd188c39e9c5d0263a0581629a550d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/file/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fi/file/package.nix b/pkgs/by-name/fi/file/package.nix
index c0f19cfe8b8c..39c185a8fb19 100644
--- a/pkgs/by-name/fi/file/package.nix
+++ b/pkgs/by-name/fi/file/package.nix
@@ -9,6 +9,7 @@
   updateAutotoolsGnuConfigScriptsHook,
   testers,
   pkgsMusl ? { }, # default to empty set to avoid CI fails with allowVariants = false
+  versionCheckHook,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -52,6 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   # In native builds, it will use the newly-compiled file instead.
   makeFlags = lib.optional (
     !lib.systems.equals stdenv.hostPlatform stdenv.buildPlatform
