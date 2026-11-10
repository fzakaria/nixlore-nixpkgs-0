From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goldboot: fix build with system libgit2
Date: Tue, 10 Nov 2026 23:15:23 +0000
Message-ID: <586457.patch.81fb14035a99@nixpkgs.nixlore.dev>
In-Reply-To: <586457@nixpkgs.nixlore.dev>
References: <586457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586457/commits/81fb14035a9980c39dcd1a4a17b8893dae2a5c5d
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goldboot/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/goldboot/package.nix b/pkgs/by-name/go/goldboot/package.nix
index 89a7e81ece51..34e59f0d9cc9 100644
--- a/pkgs/by-name/go/goldboot/package.nix
+++ b/pkgs/by-name/go/goldboot/package.nix
@@ -2,6 +2,7 @@
   fetchFromGitHub,
   rustPlatform,
   lib,
+  libgit2,
   versionCheckHook,
   pkg-config,
   zstd,
@@ -29,6 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
+    libgit2
     zstd
     OVMF
     qemu
