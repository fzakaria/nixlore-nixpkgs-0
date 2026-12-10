From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-pup: 2.7.3 -> 3.2.0
Date: Thu, 10 Dec 2026 17:40:16 +0000
Message-ID: <600438.patch.1619278276f9@nixpkgs.nixlore.dev>
In-Reply-To: <600438@nixpkgs.nixlore.dev>
References: <600438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600438/commits/1619278276f99d4d3bd9c82d5eb0d77757ec7e58
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datadog-pup/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/da/datadog-pup/package.nix b/pkgs/by-name/da/datadog-pup/package.nix
index c9e1ea723b5b..17f8ca82b4ce 100644
--- a/pkgs/by-name/da/datadog-pup/package.nix
+++ b/pkgs/by-name/da/datadog-pup/package.nix
@@ -15,7 +15,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "datadog-pup";
-  version = "2.7.3";
+  version = "3.2.0";
 
   __structuredAttrs = true;
 
@@ -23,14 +23,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "DataDog";
     repo = "pup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZM3z9pWpbLewqrBdWCp4+myailrJf4NOo7QT4hGHH9Y=";
+    hash = "sha256-B2GdEYgqOFNG5BrBI8PDFB4IWFv9fSCqqKUYrjSjvFE=";
   };
 
-  cargoHash = "sha256-VYYkwZ4bOoSUWr7XFFpc/485VUuNg4ABtr1te5bWiNA=";
+  cargoHash = "sha256-zZV93LAnP6uuiLWWN0sFevth8ytIBuxJbzpc+9L+3Ug=";
 
   postPatch = ''
-    # Set SSL_CERT_FILE again after clearing the environment in this test, otherwise it fails
-    substituteInPlace tests/governance_cli.rs \
+    # Set SSL_CERT_FILE again after clearing the environment in these test, otherwise they fail
+    substituteInPlace tests/governance_cli.rs tests/local_discovery_cli.rs \
       --replace-fail '.env_clear()' '.env_clear().env("SSL_CERT_FILE", std::env::var("SSL_CERT_FILE").unwrap_or_default())'
   '';
 
