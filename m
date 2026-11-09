From: "Colton J. McCurdy" <mccurdyc22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitrs: add libgit2 to buildInputs
Date: Mon, 09 Nov 2026 14:46:56 +0000
Message-ID: <585511.patch.6e14837f46d7@nixpkgs.nixlore.dev>
In-Reply-To: <585511@nixpkgs.nixlore.dev>
References: <585511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585511/commits/6e14837f46d712ce601e70a35e36f8e69e7d14c2
X-GitHub-Login: mccurdyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargoSetupHook now exports LIBGIT2_NO_VENDOR=1 (#537108), so
libgit2-sys no longer falls back to its vendored libgit2 and the build
fails with "no compatible system libgit2 could be found".

Assisted-by: pi 1.4.0 (Claude Opus 5.5, global.anthropic.claude-opus-5-5)
---
 pkgs/by-name/gi/gitrs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/gitrs/package.nix b/pkgs/by-name/gi/gitrs/package.nix
index 356744ae8b69..73e777c50701 100644
--- a/pkgs/by-name/gi/gitrs/package.nix
+++ b/pkgs/by-name/gi/gitrs/package.nix
@@ -7,6 +7,7 @@
   libiconv,
   rustPlatform,
   libz,
+  libgit2,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -27,6 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    libgit2
     openssl.dev
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
