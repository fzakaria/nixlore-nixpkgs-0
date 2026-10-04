From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tau-radio: unvendor openssl
Date: Sun, 04 Oct 2026 20:49:42 +0000
Message-ID: <570282.patch.b27bef259763@nixpkgs.nixlore.dev>
In-Reply-To: <570282@nixpkgs.nixlore.dev>
References: <570282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570282/commits/b27bef2597631c98c643b4508f64729a36be6c0e
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tau-radio/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tau-radio/package.nix b/pkgs/by-name/ta/tau-radio/package.nix
index fe1b1b485368..2a8a57b983f9 100644
--- a/pkgs/by-name/ta/tau-radio/package.nix
+++ b/pkgs/by-name/ta/tau-radio/package.nix
@@ -12,6 +12,7 @@
   libopus,
   libopusenc,
   libshout,
+  openssl,
 
   nix-update-script,
 }:
@@ -40,14 +41,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libopus
     libopusenc
     libshout
+    openssl
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     jack2
   ];
 
-  # fatal error: 'opus.h' file not found
-  env.NIX_CFLAGS_COMPILE = "-I${libopus.dev}/include/opus";
+  env = {
+    # fatal error: 'opus.h' file not found
+    NIX_CFLAGS_COMPILE = "-I${libopus.dev}/include/opus";
+    OPENSSL_NO_VENDOR = "true";
+  };
 
   postPatch = ''
     # The opusenc crate hardcodes `*const i8`, but bindgen generates `*const c_char`,
