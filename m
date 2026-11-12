From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gifski: fix flaky errors test
Date: Thu, 12 Nov 2026 21:41:51 +0000
Message-ID: <587389.patch.a3f89b691657@nixpkgs.nixlore.dev>
In-Reply-To: <587389@nixpkgs.nixlore.dev>
References: <587389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587389/commits/a3f89b6916577042f4c494cd4f466e93e9126f62
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gi/gifski/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/gi/gifski/package.nix b/pkgs/by-name/gi/gifski/package.nix
index f4fe0bff36d1..004ba518d5eb 100644
--- a/pkgs/by-name/gi/gifski/package.nix
+++ b/pkgs/by-name/gi/gifski/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   ffmpeg_6,
 }:
@@ -19,6 +20,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-ZppSO3TyZBbNhG+YW71+C9kMu7ok2+kbnnCRbAKsbfs=";
 
+  patches = [
+    # The `errors` test depends on thread scheduling and fails on aarch64-darwin
+    # https://github.com/ImageOptim/gifski/issues/364
+    (fetchpatch {
+      name = "verbose-assert.patch";
+      url = "https://github.com/ImageOptim/gifski/commit/cab11b8b5bc5d8cb13e036da6918ff8de74a37f5.patch";
+      hash = "sha256-1KT6awc3jjtUQVmkOEhdbVGl5nz6OLSTIUbGbeLcDNo=";
+    })
+    (fetchpatch {
+      name = "fix-errors-test.patch";
+      url = "https://github.com/ImageOptim/gifski/commit/5d78be28ad2e188da2f1509c389d2733da174366.patch";
+      hash = "sha256-i3j3otZ+2HKSggGAor0k+6F4YzjR9asUN/9ivOdI2vg=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     rustPlatform.bindgenHook
