From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upki: use system aws-lc
Date: Tue, 03 Nov 2026 02:28:35 +0000
Message-ID: <582519.patch.3b77b9fa7dd5@nixpkgs.nixlore.dev>
In-Reply-To: <582519@nixpkgs.nixlore.dev>
References: <582519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582519/commits/3b77b9fa7dd5aa57ae9e0c6683466bf8c884aa4d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now force rust packages/anything using the cargo setup hook to use
our system versions of some common libraries, including aws-lc. this
fixes the build on current staging-next.

https://hydra.nixos.org/build/351743983
---
 pkgs/by-name/up/upki/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/up/upki/package.nix b/pkgs/by-name/up/upki/package.nix
index 1f8a81a24726..d240a1d42956 100644
--- a/pkgs/by-name/up/upki/package.nix
+++ b/pkgs/by-name/up/upki/package.nix
@@ -9,6 +9,7 @@
   rustc,
   cacert,
   pkg-config,
+  aws-lc,
   openssl,
   cargo-c,
   validatePkgConfig,
@@ -42,7 +43,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cargo-c
     pkg-config
   ];
-  buildInputs = [ openssl ];
+  buildInputs = [
+    aws-lc
+    openssl
+  ];
 
   env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
 
