From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rainfrog: add sqlite to build inputs
Date: Sun, 08 Nov 2026 23:34:01 +0000
Message-ID: <585180.patch.c193279cb2e1@nixpkgs.nixlore.dev>
In-Reply-To: <585180@nixpkgs.nixlore.dev>
References: <585180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585180/commits/c193279cb2e1c5cabe4a314209826a9e0334cb94
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rainfrog/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/rainfrog/package.nix b/pkgs/by-name/ra/rainfrog/package.nix
index 861ac3e619ac..fe173f95d863 100644
--- a/pkgs/by-name/ra/rainfrog/package.nix
+++ b/pkgs/by-name/ra/rainfrog/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   libgit2,
+  sqlite,
   versionCheckHook,
   nix-update-script,
 }:
@@ -27,7 +28,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ libgit2 ];
+  buildInputs = [
+    libgit2
+    sqlite
+  ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
