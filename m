From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] radicle-artifact: fix build
Date: Sat, 07 Nov 2026 15:32:39 +0000
Message-ID: <584537.patch.a43ae76cf932@nixpkgs.nixlore.dev>
In-Reply-To: <584537@nixpkgs.nixlore.dev>
References: <584537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584537/commits/a43ae76cf9326c221db1bc4369c39903723096cf
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-artifact/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ra/radicle-artifact/package.nix b/pkgs/by-name/ra/radicle-artifact/package.nix
index 73e7d461b5dc..f229275e1ab1 100644
--- a/pkgs/by-name/ra/radicle-artifact/package.nix
+++ b/pkgs/by-name/ra/radicle-artifact/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromRadicle,
+  pkg-config,
+  libgit2,
   stdenv,
   gitMinimal,
   versionCheckHook,
@@ -22,6 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-Kk5yKuNOEf3gu7XNzsQJ54tsCExg2uRzmp8LcVDAn0E=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libgit2 ];
+
   nativeCheckInputs = [ gitMinimal ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
