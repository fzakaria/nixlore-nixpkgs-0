From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simple-http-server: enable TLS by default
Date: Sun, 22 Mar 2026 19:11:29 +0000
Message-ID: <502282.patch.faeb6a374cf1@nixpkgs.nixlore.dev>
In-Reply-To: <502282@nixpkgs.nixlore.dev>
References: <502282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502282/commits/faeb6a374cf12223ef71220fe69c9f6b9813c109
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simple-http-server/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/si/simple-http-server/package.nix b/pkgs/by-name/si/simple-http-server/package.nix
index 847ac38eebe1..e206f73c2840 100644
--- a/pkgs/by-name/si/simple-http-server/package.nix
+++ b/pkgs/by-name/si/simple-http-server/package.nix
@@ -6,6 +6,7 @@
   openssl,
   versionCheckHook,
   nix-update-script,
+  withTls ? true,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -23,10 +24,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
-
-  # Currently no tests are implemented, so we avoid building the package twice
-  doCheck = false;
+  buildInputs = lib.optional withTls openssl;
+  buildFeatures = lib.optional withTls "tls";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
