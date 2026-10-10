From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] kata-runtime: use system openssl
Date: Sat, 10 Oct 2026 14:03:06 +0000
Message-ID: <572500.patch.34534fabdcaa@nixpkgs.nixlore.dev>
In-Reply-To: <572500@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500/commits/34534fabdcaad29b7c9cc8c5b1a733eced29543e
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kata-runtime/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
index 023e7be41a6c..2d5005c614ba 100644
--- a/pkgs/by-name/ka/kata-runtime/package.nix
+++ b/pkgs/by-name/ka/kata-runtime/package.nix
@@ -54,6 +54,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ openssl ];
 
+  # Use the system OpenSSL rather than building the vendored openssl-src
+  env.OPENSSL_NO_VENDOR = 1;
+
   # cmake is only needed by the zlib-ng build of libz-sys
   dontUseCmakeConfigure = true;
 
