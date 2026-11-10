From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hygg: fix tests with system zstd
Date: Tue, 10 Nov 2026 20:06:18 +0000
Message-ID: <586353.patch.6e07b9901978@nixpkgs.nixlore.dev>
In-Reply-To: <586353@nixpkgs.nixlore.dev>
References: <586353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586353/commits/6e07b99019786e4e7a7eaa364c7051d2829282d0
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hygg/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/hy/hygg/package.nix b/pkgs/by-name/hy/hygg/package.nix
index 6f6352e57c2f..a3ea7a61b086 100644
--- a/pkgs/by-name/hy/hygg/package.nix
+++ b/pkgs/by-name/hy/hygg/package.nix
@@ -6,6 +6,8 @@
   nix-update-script,
   versionCheckHook,
   writableTmpDirAsHomeHook,
+  pkg-config,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -24,6 +26,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     writableTmpDirAsHomeHook
   ];
+
+  nativeCheckInputs = [ pkg-config ];
+
+  checkInputs = [ zstd ];
+
   checkFlags = [
     # e2e test fails since it cant find the input pdf file
     "--skip=tests::test_end_to_end"
