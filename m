From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tectonic-unwrapped: fix build with system libs
Date: Sun, 08 Nov 2026 01:28:06 +0000
Message-ID: <584783.patch.743696b736aa@nixpkgs.nixlore.dev>
In-Reply-To: <584783@nixpkgs.nixlore.dev>
References: <584783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584783/commits/743696b736aa419c86abb36e2777cda684d619a0
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/te/tectonic-unwrapped/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/te/tectonic-unwrapped/package.nix b/pkgs/by-name/te/tectonic-unwrapped/package.nix
index 328138bbf9cb..06a35326ca95 100644
--- a/pkgs/by-name/te/tectonic-unwrapped/package.nix
+++ b/pkgs/by-name/te/tectonic-unwrapped/package.nix
@@ -17,6 +17,7 @@
   installShellFiles,
 
   # buildInputs
+  aws-lc,
   fontconfig,
   harfbuzzFull,
   openssl,
@@ -47,6 +48,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildFeatures = [ "external-harfbuzz" ];
 
   buildInputs = [
+    aws-lc
     icu
     fontconfig
     harfbuzzFull
