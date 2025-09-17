From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add-determinism: Fix meta.mainProgram, add compat symlink
Date: Wed, 17 Sep 2025 10:08:44 +0000
Message-ID: <443696.patch.a0a7b1abbfbd@nixpkgs.nixlore.dev>
In-Reply-To: <443696@nixpkgs.nixlore.dev>
References: <443696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443696/commits/a0a7b1abbfbd6af0f5f109393cb83fba13b577bc
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The program has been renamed to add-det in 0.7.0, and upstream
recommends distros add a compatibility symlink. [1] The symlink approach
has been taken by Arch Linux. [2]

Correct meta.mainProgram to point to add-det, and add this symlink as
was recommended.

[1]: https://github.com/keszybz/add-determinism/releases/tag/v0.7.0
[2]: https://gitlab.archlinux.org/archlinux/packaging/packages/add-determinism/-/blob/5be4e2122665d4eb207239b82ec73ea1107784e2/PKGBUILD
---
 pkgs/by-name/ad/add-determinism/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/add-determinism/package.nix b/pkgs/by-name/ad/add-determinism/package.nix
index 74dc8905a88c..24caac1a74ba 100644
--- a/pkgs/by-name/ad/add-determinism/package.nix
+++ b/pkgs/by-name/ad/add-determinism/package.nix
@@ -28,6 +28,10 @@ rustPlatform.buildRustPackage rec {
     ln -s ${./Cargo.lock} Cargo.lock
   '';
 
+  postInstall = ''
+    ln -s add-det $out/bin/add-determinism
+  '';
+
   doCheck = !stdenv.hostPlatform.isDarwin; # it seems to be running forever on darwin
 
   nativeBuildInputs = [
@@ -47,6 +51,6 @@ rustPlatform.buildRustPackage rec {
       sharzy
     ];
     platforms = lib.platforms.all;
-    mainProgram = "add-determinism";
+    mainProgram = "add-det";
   };
 }
