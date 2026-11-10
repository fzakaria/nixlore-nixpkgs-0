From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moshi: fix build with system zstd
Date: Tue, 10 Nov 2026 20:34:42 +0000
Message-ID: <586376.patch.f1dd5808785b@nixpkgs.nixlore.dev>
In-Reply-To: <586376@nixpkgs.nixlore.dev>
References: <586376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586376/commits/f1dd5808785bca2fac5b0f6dad1eb5f6d2b79cb4
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moshi/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mo/moshi/package.nix b/pkgs/by-name/mo/moshi/package.nix
index 337e09c599b5..07e28ee5ad90 100644
--- a/pkgs/by-name/mo/moshi/package.nix
+++ b/pkgs/by-name/mo/moshi/package.nix
@@ -15,6 +15,7 @@
   oniguruma,
   openssl,
   sentencepiece,
+  zstd,
   alsa-lib,
 
   # passthru
@@ -78,6 +79,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     oniguruma
     openssl
     sentencepiece
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
