From: "FKouhai" <frandres00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulletty: fix hydra buildfailure from issue #585359
Date: Mon, 09 Nov 2026 13:30:19 +0000
Message-ID: <585457.patch.32a23527e31b@nixpkgs.nixlore.dev>
In-Reply-To: <585457@nixpkgs.nixlore.dev>
References: <585457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585457/commits/32a23527e31b2a0194433777cb61a348589cd6e2
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* links oniguruma (libonig) on compile time
---
 pkgs/by-name/bu/bulletty/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/bulletty/package.nix b/pkgs/by-name/bu/bulletty/package.nix
index 612c8007c36e..27f4793254e9 100644
--- a/pkgs/by-name/bu/bulletty/package.nix
+++ b/pkgs/by-name/bu/bulletty/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
+  oniguruma,
   versionCheckHook,
   nix-update-script,
 }:
@@ -29,12 +30,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    oniguruma
+  ];
 
   checkInputs = [ cacert ];
 
-  env.OPENSSL_NO_VENDOR = true;
-
   # Upstream test binds a localhost TCP listener
   __darwinAllowLocalNetworking = true;
   sandboxProfile = ''
