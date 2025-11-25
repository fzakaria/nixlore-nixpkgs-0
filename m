From: "Jonas Fierlings" <fnoegip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] committed: fix build on darwin
Date: Tue, 25 Nov 2025 00:56:04 +0000
Message-ID: <464758.patch.979309e09b0b@nixpkgs.nixlore.dev>
In-Reply-To: <464758@nixpkgs.nixlore.dev>
References: <464758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464758/commits/979309e09b0bc8ecb719f9599c7f46a69acc3ef7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libz workaround was added in #376192 so that the package built on
darwin. Since upstream has updated their dependency on the `libz-sys`
crate we can build libz from source again.

(cherry picked from commit 4849874f9d7194a6f16e045f4d8316a0656d1b4b)
---
 pkgs/by-name/co/committed/package.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/by-name/co/committed/package.nix b/pkgs/by-name/co/committed/package.nix
index 92a3992d4428..5a6203969511 100644
--- a/pkgs/by-name/co/committed/package.nix
+++ b/pkgs/by-name/co/committed/package.nix
@@ -1,12 +1,10 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   rustPlatform,
   versionCheckHook,
   nix-update-script,
   git,
-  libz,
 }:
 let
   version = "1.1.8";
@@ -24,14 +22,6 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-W6znChJaDPKdqACDGrVRyEYWKGRinZKLb/21fze2t0c=";
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    # Until upstream bumps the libz-sys dependency to >= 1.1.15 the build fails on unstable
-    # nixpkgs with macOS, because the following commit is not part of libz-sys < 1.1.15:
-    # https://github.com/madler/zlib/commit/4bd9a71f3539b5ce47f0c67ab5e01f3196dc8ef9
-    # Instead, use the nixpkgs libz so that libz-sys does not have to be built.
-    libz
-  ];
-
   nativeCheckInputs = [
     git
   ];
