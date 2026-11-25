From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-commander-rs: 0.11.0 -> 0.13.0
Date: Wed, 25 Nov 2026 09:38:53 +0000
Message-ID: <592958.patch.1df4055c91e3@nixpkgs.nixlore.dev>
In-Reply-To: <592958@nixpkgs.nixlore.dev>
References: <592958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592958/commits/1df4055c91e307c3501330421ddb3a2fb5fdb4a5
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-commander-rs/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-commander-rs/package.nix b/pkgs/by-name/ma/matrix-commander-rs/package.nix
index 85097f977d97..bbf818e5e963 100644
--- a/pkgs/by-name/ma/matrix-commander-rs/package.nix
+++ b/pkgs/by-name/ma/matrix-commander-rs/package.nix
@@ -1,6 +1,8 @@
 {
   lib,
   fetchFromGitHub,
+  aws-lc,
+  cacert,
   openssl,
   pkg-config,
   rustPlatform,
@@ -11,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-commander-rs";
-  version = "0.11.0";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "8go";
     repo = "matrix-commander-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eWD1nj+xRWNkyC3lM/hIZACI2i1Awl9NTgslR8rJZSc=";
+    hash = "sha256-bdfdnMhV1O13iDL8WwL4pX8y6DTfHdBULaXdvcYObYk=";
   };
 
-  cargoHash = "sha256-OWuKwaJfwOAtwtN0so/afWeHq2oslAT2YahnJC0QB6w=";
+  cargoHash = "sha256-jsPrjoAovyGeXe+ZFs2iIHC6Bs1hZv0hTFNPvvSwoqQ=";
 
   __structuredAttrs = true;
 
@@ -30,10 +32,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     openssl
     sqlite
   ];
 
+  nativeCheckInputs = [ cacert ];
+
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--version-regex"
