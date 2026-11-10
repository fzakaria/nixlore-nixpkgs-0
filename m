From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geode-cli: fix build with system libgit2 and zstd
Date: Tue, 10 Nov 2026 16:53:44 +0000
Message-ID: <586253.patch.a3adb25b9fd9@nixpkgs.nixlore.dev>
In-Reply-To: <586253@nixpkgs.nixlore.dev>
References: <586253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586253/commits/a3adb25b9fd9ac9ab7874d639b33e565e4bff148
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geode-cli/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ge/geode-cli/package.nix b/pkgs/by-name/ge/geode-cli/package.nix
index 6be7eb21de0d..8d75f79be2af 100644
--- a/pkgs/by-name/ge/geode-cli/package.nix
+++ b/pkgs/by-name/ge/geode-cli/package.nix
@@ -7,6 +7,8 @@
   installShellFiles,
   pkg-config,
   openssl,
+  libgit2,
+  zstd,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "geode-cli";
@@ -29,7 +31,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    libgit2
     openssl
+    zstd
   ];
 
   postFixup = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
