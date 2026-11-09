From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] h5v: add missing `zstd` dependency
Date: Mon, 09 Nov 2026 20:15:29 +0000
Message-ID: <585673.patch.25297ff4e77c@nixpkgs.nixlore.dev>
In-Reply-To: <585673@nixpkgs.nixlore.dev>
References: <585673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585673/commits/25297ff4e77c21fbf37912beba86e1f21e9edd88
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build on `master` fails as
https://hydra.nixos.org/build/352377522::

```
The system library `libzstd` required by crate `zstd-sys` was not found.
```

ZHF: #584347
---
 pkgs/by-name/h5/h5v/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/h5/h5v/package.nix b/pkgs/by-name/h5/h5v/package.nix
index 5fd4de17524c..e74027986362 100644
--- a/pkgs/by-name/h5/h5v/package.nix
+++ b/pkgs/by-name/h5/h5v/package.nix
@@ -5,6 +5,7 @@
   cmake,
   pkg-config,
   fontconfig,
+  zstd,
   nix-update-script,
   versionCheckHook,
 }:
@@ -35,6 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     fontconfig
+    zstd
   ];
 
   checkFlags = [
