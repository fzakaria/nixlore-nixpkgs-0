From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustup-toolchain-install-master: fix build with system aws-lc
Date: Tue, 10 Nov 2026 21:04:04 +0000
Message-ID: <586396.patch.6f0db98e2a72@nixpkgs.nixlore.dev>
In-Reply-To: <586396@nixpkgs.nixlore.dev>
References: <586396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586396/commits/6f0db98e2a725c08cc24b76dafe645a0b80f274d
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustup-toolchain-install-master/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ru/rustup-toolchain-install-master/package.nix b/pkgs/by-name/ru/rustup-toolchain-install-master/package.nix
index 8881737d13ad..bdd41c6561bc 100644
--- a/pkgs/by-name/ru/rustup-toolchain-install-master/package.nix
+++ b/pkgs/by-name/ru/rustup-toolchain-install-master/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aws-lc,
   rustPlatform,
   fetchFromGitHub,
   stdenv,
@@ -37,6 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
+    aws-lc
     openssl
     xz
   ];
