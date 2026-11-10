From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cook-cli: fix system libraries
Date: Tue, 10 Nov 2026 21:13:12 +0000
Message-ID: <586408.patch.ea3d95546e42@nixpkgs.nixlore.dev>
In-Reply-To: <586408@nixpkgs.nixlore.dev>
References: <586408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586408/commits/ea3d95546e42309c0e0df01bdb135a5da6f19f0d
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cook-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/cook-cli/package.nix b/pkgs/by-name/co/cook-cli/package.nix
index 59eb0705aa88..603ab2666640 100644
--- a/pkgs/by-name/co/cook-cli/package.nix
+++ b/pkgs/by-name/co/cook-cli/package.nix
@@ -6,6 +6,7 @@
   rustPlatform,
   pkg-config,
   openssl,
+  sqlite,
   nodejs,
   nix-update-script,
 }:
@@ -34,6 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    sqlite
   ];
 
   env.OPENSSL_NO_VENDOR = 1;
