From: "RogueOneEcho" <Um9ndWVPbmVFY2hv@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caesura: 0.31.0 -> 0.32.0
Date: Sun, 11 Oct 2026 14:03:42 +0000
Message-ID: <572822.patch.ac8a3a805049@nixpkgs.nixlore.dev>
In-Reply-To: <572822@nixpkgs.nixlore.dev>
References: <572822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572822/commits/ac8a3a80504960df4ef1ebb75111efdc8d6f0f45
X-GitHub-Login: RogueOneEcho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/RogueOneEcho/caesura/releases/tag/v0.32.0

- Drop spectrogram width patch
- Drop `cacert`, `SSL_CERT_FILE` and `CAESURA_NIX`; tests no longer make HTTP requests
- Add install check with `caesura version --offline`
---
 pkgs/by-name/ca/caesura/package.nix | 25 +++++++------------------
 1 file changed, 7 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ca/caesura/package.nix b/pkgs/by-name/ca/caesura/package.nix
index ff1ef9060abe..3b16e91fe402 100644
--- a/pkgs/by-name/ca/caesura/package.nix
+++ b/pkgs/by-name/ca/caesura/package.nix
@@ -1,9 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch2,
   rustPlatform,
-  cacert,
   writableTmpDirAsHomeHook,
   flac,
   lame,
@@ -19,39 +17,25 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "caesura";
-  version = "0.31.0";
+  version = "0.32.0";
 
   src = fetchFromGitHub {
     owner = "RogueOneEcho";
     repo = "caesura";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+REt+MKImO7fnYWJ32P6mKzulGJTnxc+9ednVF5aCJU=";
+    hash = "sha256-7PRYjKwnLiHLQ0+egzwf3YAmyu6+/2ysHfMmyv/VUZY=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "normalize-sox-dependent-full-spectrogram-widths.patch";
-      url = "https://github.com/RogueOneEcho/caesura/commit/3af818ae35a3e18f444c889d9d3b88294f4f110f.patch?full_index=1";
-      hash = "sha256-znAbk6hFVj198BUUwwDo76SWei0cKINeXzlYEFvTwHA=";
-    })
-  ];
-
   cargoHash = "sha256-0+vZma8AC44XqVHzmJT/roV7sy8w6DYhujRK9N91J5c=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
   ];
   nativeCheckInputs = [
-    cacert
     writableTmpDirAsHomeHook
   ]
   ++ runtimeDeps;
 
-  env = {
-    CAESURA_NIX = "1";
-    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-  };
-
   postPatch = ''
     substituteInPlace Cargo.toml crates/*/Cargo.toml \
       --replace-fail 'version = "0.0.0"' 'version = "${finalAttrs.version}"'
@@ -68,6 +52,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --prefix PATH : ${lib.makeBinPath finalAttrs.passthru.runtimeDeps}
   '';
 
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/caesura version --offline
+  '';
+
   passthru = {
     inherit runtimeDeps;
   };
