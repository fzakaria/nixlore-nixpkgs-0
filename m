From: "Jory Severijnse" <jory@severijnse.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] cfait: use cacert in nativeCheckInputs
Date: Sat, 17 Oct 2026 11:59:01 +0000
Message-ID: <575223.patch.41cad62755b1@nixpkgs.nixlore.dev>
In-Reply-To: <575223@nixpkgs.nixlore.dev>
References: <575223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575223/commits/41cad62755b19a8a301fca93f2c0385647437bcd
X-GitHub-Login: JorySeverijnse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfait/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
index 1d83c4f3b948..6d8a62ccaa85 100644
--- a/pkgs/by-name/cf/cfait/package.nix
+++ b/pkgs/by-name/cf/cfait/package.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ openssl ];
 
-  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+  nativeCheckInputs = [ cacert ];
 
   meta = {
     description = "Fast, offline-first CalDAV and local task manager";
