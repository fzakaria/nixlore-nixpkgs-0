From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] veryl: fix build with system libraries
Date: Wed, 11 Nov 2026 20:48:33 +0000
Message-ID: <586901.patch.a01564ad5046@nixpkgs.nixlore.dev>
In-Reply-To: <586901@nixpkgs.nixlore.dev>
References: <586901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586901/commits/a01564ad5046bc34af52f6fb3173a28eb6966db5
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/veryl/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ve/veryl/package.nix b/pkgs/by-name/ve/veryl/package.nix
index 06e364c2ba54..3f2293f0ddc7 100644
--- a/pkgs/by-name/ve/veryl/package.nix
+++ b/pkgs/by-name/ve/veryl/package.nix
@@ -4,7 +4,9 @@
   fetchFromGitHub,
   pkg-config,
   installShellFiles,
+  aws-lc,
   dbus,
+  zstd,
   writableTmpDirAsHomeHook,
   git,
   stdenv,
@@ -30,7 +32,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     dbus
+    zstd
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
