From: "nanoyaki" <contact@nanoyaki.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] phpantom-lsp: de-vendor zstd
Date: Fri, 16 Oct 2026 18:35:59 +0000
Message-ID: <574930.patch.f3063c738ee8@nixpkgs.nixlore.dev>
In-Reply-To: <574930@nixpkgs.nixlore.dev>
References: <574930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574930/commits/f3063c738ee892a20cc8e44e36000672dd4c7f90
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpantom-lsp/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ph/phpantom-lsp/package.nix b/pkgs/by-name/ph/phpantom-lsp/package.nix
index ee2928dfcec7..bdb6ba1ac905 100644
--- a/pkgs/by-name/ph/phpantom-lsp/package.nix
+++ b/pkgs/by-name/ph/phpantom-lsp/package.nix
@@ -5,6 +5,8 @@
   versionCheckHook,
   _experimental-update-script-combinators,
   nix-update-script,
+  pkg-config,
+  zstd,
 }:
 let
   stubsSrc = fetchFromGitHub {
@@ -38,6 +40,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-PH2Q38v2eX51jwHjGEObbaiJKZdv4qf/8eup0d97Iis=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  env.ZSTD_SYS_USE_PKG_CONFIG = "1";
+  buildInputs = [ zstd ];
+
   checkFlags = [
     "--test"
     "completion_inheritance"
