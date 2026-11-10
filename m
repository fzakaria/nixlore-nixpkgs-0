From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sourcepawn-studio: fix build with system zstd
Date: Tue, 10 Nov 2026 16:59:58 +0000
Message-ID: <586256.patch.ec8f7e22fdc1@nixpkgs.nixlore.dev>
In-Reply-To: <586256@nixpkgs.nixlore.dev>
References: <586256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586256/commits/ec8f7e22fdc108d32d368b4217c3ac637511a1da
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sourcepawn-studio/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sourcepawn-studio/package.nix b/pkgs/by-name/so/sourcepawn-studio/package.nix
index 04cb0fc52393..6d676e5cc521 100644
--- a/pkgs/by-name/so/sourcepawn-studio/package.nix
+++ b/pkgs/by-name/so/sourcepawn-studio/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   openssl,
   nix-update-script,
+  zstd,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sourcepawn-studio";
@@ -21,7 +22,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    zstd
+  ];
 
   checkFlags = [
     # requires rustup and rustfmt
