From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] upki: use cacert setup hook
Date: Wed, 11 Nov 2026 19:16:55 +0000
Message-ID: <586869.patch.7644aaee3bd0@nixpkgs.nixlore.dev>
In-Reply-To: <586869@nixpkgs.nixlore.dev>
References: <586869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586869/commits/7644aaee3bd0802186dbff63dd0963a2e695c111
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upki/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/up/upki/package.nix b/pkgs/by-name/up/upki/package.nix
index 2af9b14cabfc..e5d473c899e3 100644
--- a/pkgs/by-name/up/upki/package.nix
+++ b/pkgs/by-name/up/upki/package.nix
@@ -39,6 +39,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--package=upki-cli"
   ];
 
+  nativeCheckInputs = [ cacert ];
+
   nativeBuildInputs = [
     cargo-c
     pkg-config
@@ -48,8 +50,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
 
-  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-
   postBuild = ''
     ${buildPackages.rust.envVars.setEnv} cargo cbuild --release --frozen \
       --package=upki \
