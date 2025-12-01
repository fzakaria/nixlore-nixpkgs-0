From: "Petr Portnov" <mrjarviscraft@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cargo-bundle: unstable-2023-08-18 -> 0.9.0
Date: Mon, 01 Dec 2025 14:57:04 +0000
Message-ID: <466845.patch.d72a9617f03f@nixpkgs.nixlore.dev>
In-Reply-To: <466845@nixpkgs.nixlore.dev>
References: <466845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466845/commits/d72a9617f03f629a5a28d198fccaf29bf42f3589
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7a6dab87e68048516587f9ed033524ea9df8ab2f)
---
 pkgs/by-name/ca/cargo-bundle/package.nix | 32 +++++++++++++++++-------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-bundle/package.nix b/pkgs/by-name/ca/cargo-bundle/package.nix
index d1f0ff50d118..bd4c9a5f2753 100644
--- a/pkgs/by-name/ca/cargo-bundle/package.nix
+++ b/pkgs/by-name/ca/cargo-bundle/package.nix
@@ -6,39 +6,53 @@
   stdenv,
   libxkbcommon,
   wayland,
+  openssl,
+  squashfsTools,
+  makeWrapper,
+  versionCheckHook,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-bundle";
-  # the latest stable release fails to build on darwin
-  version = "unstable-2023-08-18";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "burtonageo";
     repo = "cargo-bundle";
-    rev = "c9f7a182d233f0dc4ad84e10b1ffa0d44522ea43";
-    hash = "sha256-n+c83pmCvFdNRAlcadmcZvYj+IRqUYeE8CJVWWYbWDQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8Ulah5NtjQh5dIB/nhTrDstnaub4LS9iH33E1iv1JpY=";
   };
 
-  cargoHash = "sha256-g898Oelrk/ok52raTEDhgtQ9psc0PFHd/uNnk1QeXCs=";
+  cargoHash = "sha256-qE0ZDq0UJHfsivvI1W44u/pVjKMDGrghSl7sfau/pIY=";
 
   nativeBuildInputs = [
     pkg-config
+    makeWrapper
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     libxkbcommon
     wayland
+    openssl
   ];
 
-  meta = with lib; {
+  postFixup = ''
+    wrapProgram $out/bin/cargo-bundle \
+      --prefix PATH : ${lib.makeBinPath [ squashfsTools ]}
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  meta = {
     description = "Wrap rust executables in OS-specific app bundles";
     mainProgram = "cargo-bundle";
     homepage = "https://github.com/burtonageo/cargo-bundle";
-    license = with licenses; [
+    license = with lib.licenses; [
       asl20
       mit
     ];
     maintainers = [ lib.maintainers.progrm_jarvis ];
   };
-}
+})
