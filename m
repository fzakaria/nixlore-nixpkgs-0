From: "Artur Sannikov" <git-sign@asannikov.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] managarr: fix build
Date: Sat, 14 Nov 2026 17:13:03 +0000
Message-ID: <588279.patch.28d4febe4611@nixpkgs.nixlore.dev>
In-Reply-To: <588279@nixpkgs.nixlore.dev>
References: <588279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588279/commits/28d4febe4611abdcfd2fdb5c5d594a9d75d7fd7b
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/managarr/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/managarr/package.nix b/pkgs/by-name/ma/managarr/package.nix
index a80e99f8cff1..bbf5a2acd877 100644
--- a/pkgs/by-name/ma/managarr/package.nix
+++ b/pkgs/by-name/ma/managarr/package.nix
@@ -1,8 +1,11 @@
 {
   lib,
+  aws-lc,
+  pkg-config,
   fetchFromGitHub,
   rustPlatform,
   perl,
+  openssl,
   cacert,
 }:
 
@@ -21,7 +24,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-A0gA56I+3vsGH0i6joXCsZiLjGct9m1F/Wx/pT2Mjws=";
 
-  nativeBuildInputs = [ perl ];
+  nativeBuildInputs = [
+    perl
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+    openssl
+  ];
 
   env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
 
