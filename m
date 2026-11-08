From: =?utf-8?q?G=C3=BCrkan?= <gitoperations@gurkan.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sheldon: link against system libgit2
Date: Sun, 08 Nov 2026 18:43:36 +0000
Message-ID: <585043.patch.5d32767c0f81@nixpkgs.nixlore.dev>
In-Reply-To: <585043@nixpkgs.nixlore.dev>
References: <585043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585043/commits/5d32767c0f81b50331ae273979c60bc81b64f305
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/sheldon/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sh/sheldon/package.nix b/pkgs/by-name/sh/sheldon/package.nix
index 15b850d6836a..845aa0535056 100644
--- a/pkgs/by-name/sh/sheldon/package.nix
+++ b/pkgs/by-name/sh/sheldon/package.nix
@@ -5,6 +5,7 @@
   rustPlatform,
   pkg-config,
   openssl,
+  libgit2,
   installShellFiles,
   curl,
 }:
@@ -24,6 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    libgit2
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     curl
