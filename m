From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwninit: fix build with system zstd
Date: Tue, 10 Nov 2026 14:53:22 +0000
Message-ID: <586162.patch.a7ca52ba1f81@nixpkgs.nixlore.dev>
In-Reply-To: <586162@nixpkgs.nixlore.dev>
References: <586162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586162/commits/a7ca52ba1f818cec3190010804c83b9e7869c969
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pw/pwninit/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pw/pwninit/package.nix b/pkgs/by-name/pw/pwninit/package.nix
index 562e081aa499..3b6b33f56267 100644
--- a/pkgs/by-name/pw/pwninit/package.nix
+++ b/pkgs/by-name/pw/pwninit/package.nix
@@ -7,6 +7,7 @@
   makeBinaryWrapper,
   pkg-config,
   xz,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -23,6 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     openssl
     xz
+    zstd
   ];
   nativeBuildInputs = [
     pkg-config
