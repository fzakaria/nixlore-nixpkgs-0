From: "Philipp Fruck" <dev@p-fruck.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] presenterm: Remove sixel feature
Date: Tue, 17 Feb 2026 12:54:56 +0000
Message-ID: <491385.patch.4ae915c901fb@nixpkgs.nixlore.dev>
In-Reply-To: <491385@nixpkgs.nixlore.dev>
References: <491385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491385/commits/4ae915c901fb9029f4b1117b13439c33b4f666c7
X-GitHub-Login: p-fruck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sixel is now enabled by default and implemented using `icy_sixel` crate
---
 pkgs/by-name/pr/presenterm/package.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/by-name/pr/presenterm/package.nix b/pkgs/by-name/pr/presenterm/package.nix
index b0f38b74c86f..8822bc7a76f9 100644
--- a/pkgs/by-name/pr/presenterm/package.nix
+++ b/pkgs/by-name/pr/presenterm/package.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   makeBinaryWrapper,
   lld,
-  libsixel,
   versionCheckHook,
   nix-update-script,
 }:
@@ -31,10 +30,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       lld
     ];
 
-  buildInputs = [
-    libsixel
-  ];
-
   cargoHash = "sha256-OlZXf8Wg32mXGDGbavLVf1ELoqqSmc8z9DNpvGOfAJ8=";
 
   env = lib.optionalAttrs (isDarwin && isx86_64) {
@@ -46,12 +41,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=external_snippet"
   ];
 
-  # sixel-sys is dynamically linked to libsixel
-  postInstall = lib.optionalString isDarwin ''
-    wrapProgram $out/bin/presenterm \
-      --prefix DYLD_LIBRARY_PATH : "${lib.makeLibraryPath [ libsixel ]}"
-  '';
-
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
