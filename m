From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] function-runner: fix build with system aws-lc and zstd
Date: Tue, 10 Nov 2026 20:37:23 +0000
Message-ID: <586378.patch.1d54af6cf39c@nixpkgs.nixlore.dev>
In-Reply-To: <586378@nixpkgs.nixlore.dev>
References: <586378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586378/commits/1d54af6cf39cda47c95a87d1c516136091e3c2fa
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/function-runner/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fu/function-runner/package.nix b/pkgs/by-name/fu/function-runner/package.nix
index e53d3b06854f..e8f091974d77 100644
--- a/pkgs/by-name/fu/function-runner/package.nix
+++ b/pkgs/by-name/fu/function-runner/package.nix
@@ -4,7 +4,9 @@
   writableTmpDirAsHomeHook,
   rustPlatform,
   pkg-config,
+  aws-lc,
   openssl,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -26,7 +28,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    aws-lc
+    openssl
+    zstd
+  ];
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
