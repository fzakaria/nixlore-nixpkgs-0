From: "FlashOnFire_" <flashonfire@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxicloud: 0.6.0 -> 0.8.1
Date: Wed, 24 Jun 2026 08:55:21 +0000
Message-ID: <534863.patch.2788763b478e@nixpkgs.nixlore.dev>
In-Reply-To: <534863@nixpkgs.nixlore.dev>
References: <534863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534863/commits/2788763b478ee792202f46fc14d515545ee40ac8
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxicloud/package.nix | 39 +++++++++++++++++++++++-----
 1 file changed, 33 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ox/oxicloud/package.nix b/pkgs/by-name/ox/oxicloud/package.nix
index 11a83e473327..31027047f7cf 100644
--- a/pkgs/by-name/ox/oxicloud/package.nix
+++ b/pkgs/by-name/ox/oxicloud/package.nix
@@ -5,10 +5,12 @@
   openssl,
   pkg-config,
   rustPlatform,
+  buildNpmPackage,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oxicloud";
-  version = "0.6.0";
+  version = "0.8.1";
 
   __structuredAttrs = true;
 
@@ -16,14 +18,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "AtalayaLabs";
     repo = "OxiCloud";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7alpcK0KYg+ZusK2K7FPdQMLdPrawvL5wsfB6NpSXQw=";
+    hash = "sha256-vfVh1yqVYQD43RsTqUn2gVR6MldYG0MC0cdRWPZ6rRk=";
   };
 
-  cargoHash = "sha256-4gxpTCsS1W2CmRzdnRcsuRe+kr+TgG4hjkzdgihop5I=";
+  cargoHash = "sha256-sEO8Q980S/jXR8SoI1hTPA+gvV7pNZ8ZD7re5qlSJwY=";
 
   nativeBuildInputs = [
-    makeBinaryWrapper
     pkg-config
+    makeBinaryWrapper
   ];
   buildInputs = [ openssl ];
 
@@ -35,16 +37,41 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rm -f .cargo/config.toml
   '';
 
+  oxicloud-front = buildNpmPackage (frontFinalAttrs: {
+    pname = "oxicloud-front";
+    inherit (finalAttrs) version src;
+    sourceRoot = "${frontFinalAttrs.src.name}/frontend";
+
+    npmDepsHash = "sha256-dn9vEk84AYaqfhBhf2obsfQBYUPkE5qyjXalFNNziXw=";
+
+    postPatch = ''
+      substituteInPlace svelte.config.js \
+        --replace "'../static-dist'" "'static-dist'"
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      cp -r static-dist $out
+      runHook postInstall
+    '';
+  });
+
   postInstall = ''
     mkdir -p $out/share/oxicloud
-    cp -r static-dist $out/share/oxicloud/static
   '';
 
   postFixup = ''
     wrapProgram $out/bin/oxicloud \
-      --set-default OXICLOUD_STATIC_PATH $out/share/oxicloud/static
+      --set-default OXICLOUD_STATIC_PATH ${finalAttrs.oxicloud-front}
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--subpackage"
+      "oxicloud-front"
+    ];
+  };
+
   meta = {
     description = "Ultra-fast, secure & lightweight self-hosted cloud storage";
     homepage = "https://github.com/AtalayaLabs/OxiCloud";
