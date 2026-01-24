From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openttd: add versionCheckHook
Date: Sat, 24 Jan 2026 21:57:25 +0000
Message-ID: <483474.patch.c4fecda6020d@nixpkgs.nixlore.dev>
In-Reply-To: <483474@nixpkgs.nixlore.dev>
References: <483474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483474/commits/c4fecda6020d131c1a42553e907f42902ab6934b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
index e6f1f4e6f90b..02d2d813973d 100644
--- a/pkgs/by-name/op/openttd/package.nix
+++ b/pkgs/by-name/op/openttd/package.nix
@@ -36,6 +36,7 @@
   libjack2,
   makeWrapper,
   buildPackages,
+  versionCheckHook,
 }:
 
 let
@@ -112,6 +113,9 @@ stdenv.mkDerivation (finalAttrs: {
     libjack2
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   strictDeps = true;
 
   postPatch = ''
