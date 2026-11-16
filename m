From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-pup: 1.3.3 -> 2.5.1
Date: Mon, 16 Nov 2026 21:28:33 +0000
Message-ID: <589185.patch.907f9dab6f69@nixpkgs.nixlore.dev>
In-Reply-To: <589185@nixpkgs.nixlore.dev>
References: <589185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589185/commits/907f9dab6f692f04c54708ee5888310857ecdd99
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datadog-pup/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/da/datadog-pup/package.nix b/pkgs/by-name/da/datadog-pup/package.nix
index 9ddd3298338f..19d5fa274b6f 100644
--- a/pkgs/by-name/da/datadog-pup/package.nix
+++ b/pkgs/by-name/da/datadog-pup/package.nix
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "datadog-pup";
-  version = "2.3.3";
+  version = "2.5.1";
 
   __structuredAttrs = true;
 
@@ -22,10 +22,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "DataDog";
     repo = "pup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pk/ak21mY+k0TNoH7SaVVWysdGmhwfSvaNFJFoGSbFU=";
+    hash = "sha256-eGYpg560f3o9/I8TckjW4JgfJfV/6vi1exx/TQr5+Yg=";
   };
 
-  cargoHash = "sha256-8OEL9r+yKBjfEeaenQ1B14NvLJeq5alnmZIoD1v5e4Y=";
+  cargoHash = "sha256-2LcuZ8dFzdr24d7ySuba7HvEkoryzDgufvpD2whcgPs=";
+
+  postPatch = ''
+    # Set SSL_CERT_FILE again after clearing the environment in this test, otherwise it fails
+    substituteInPlace tests/governance_cli.rs \
+      --replace-fail '.env_clear()' '.env_clear().env("SSL_CERT_FILE", std::env::var("SSL_CERT_FILE").unwrap_or_default())'
+  '';
 
   checkType = "debug";
   dontUseCargoParallelTests = true;
@@ -41,6 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    cacert
     writableTmpDirAsHomeHook
   ];
 
@@ -63,10 +70,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doInstallCheck = true;
 
-  preCheck = ''
-    export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
