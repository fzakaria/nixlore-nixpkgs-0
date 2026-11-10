From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lstr: fix build with system libgit2
Date: Tue, 10 Nov 2026 17:59:20 +0000
Message-ID: <586296.patch.94fd7ec9a189@nixpkgs.nixlore.dev>
In-Reply-To: <586296@nixpkgs.nixlore.dev>
References: <586296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586296/commits/94fd7ec9a18999a6474b6dd3cd3d19e7b33b4bff
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lstr/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ls/lstr/package.nix b/pkgs/by-name/ls/lstr/package.nix
index 81def2cedee0..d81caa406b68 100644
--- a/pkgs/by-name/ls/lstr/package.nix
+++ b/pkgs/by-name/ls/lstr/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   gitMinimal,
   openssl,
+  libgit2,
   versionCheckHook,
 }:
 
@@ -24,7 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ (lib.getDev openssl) ];
+  buildInputs = [
+    (lib.getDev openssl)
+    libgit2
+  ];
 
   nativeCheckInputs = [ gitMinimal ];
 
