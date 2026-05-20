From: "Chloe A" <chloe@sapphic.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustical: 0.12.13 -> 0.12.15
Date: Wed, 20 May 2026 20:46:02 +0000
Message-ID: <522373.patch.2cf109c0c382@nixpkgs.nixlore.dev>
In-Reply-To: <522373@nixpkgs.nixlore.dev>
References: <522373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522373/commits/2cf109c0c3820e2c7b9ee802e74acbebed1f6174
X-GitHub-Login: SapphoSys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:

https://github.com/lennart-k/rustical/releases/tag/v0.12.14

https://github.com/lennart-k/rustical/releases/tag/v0.12.15

https://github.com/lennart-k/rustical/compare/v0.12.13...v0.12.14

https://github.com/lennart-k/rustical/compare/v0.12.14...v0.12.15
---
 pkgs/by-name/ru/rustical/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ru/rustical/package.nix b/pkgs/by-name/ru/rustical/package.nix
index 8f5c48fb564e..07f244b5b22e 100644
--- a/pkgs/by-name/ru/rustical/package.nix
+++ b/pkgs/by-name/ru/rustical/package.nix
@@ -4,27 +4,31 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
+  cacert,
   nixosTests,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustical";
-  version = "0.12.13";
+  version = "0.12.15";
 
   src = fetchFromGitHub {
     owner = "lennart-k";
     repo = "rustical";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A6b4iWPVu/HrBtzNMS7rTann75EOwbegjhNQ0amOEXg=";
+    hash = "sha256-ll7CFxYpzseYstBLe60VhYgvCYtobWeZ9/trBPTCSMg=";
   };
 
-  cargoHash = "sha256-Pbx3o8+/egm5xzPlRH2lF+ja7Sibv+F1NtCpYXiO1hU=";
+  cargoHash = "sha256-eqY5xzlPOlGSqqegTWTHeLR+YJb9l52Ku2yGVfflQkk=";
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ openssl ];
 
-  env.OPENSSL_NO_VENDOR = true;
+  env = {
+    OPENSSL_NO_VENDOR = true;
+    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+  };
 
   passthru.tests = {
     inherit (nixosTests) rustical;
