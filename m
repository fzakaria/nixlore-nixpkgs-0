From: =?utf-8?q?L=C3=A9ana?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pqrs: use system zstd
Date: Sun, 08 Nov 2026 08:51:08 +0000
Message-ID: <584865.patch.e43d6ec98911@nixpkgs.nixlore.dev>
In-Reply-To: <584865@nixpkgs.nixlore.dev>
References: <584865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584865/commits/e43d6ec989111287a42016a39c8d446755333f23
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #570944.

ZHF: #584347
---
 pkgs/by-name/pq/pqrs/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/pq/pqrs/package.nix b/pkgs/by-name/pq/pqrs/package.nix
index 3097446eeaa1..dd07bbd87095 100644
--- a/pkgs/by-name/pq/pqrs/package.nix
+++ b/pkgs/by-name/pq/pqrs/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  zstd,
+  pkg-config,
   versionCheckHook,
 }:
 
@@ -21,6 +23,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-P3yTmECj0K0mjWUiWlQCwuQVbnbVR1xFV5cE8Uo3U90=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    zstd
+  ];
+
   doInstallCheck = true;
 
   meta = {
