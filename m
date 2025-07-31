From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] gnupg: Enable test suite
Date: Thu, 31 Jul 2025 00:44:42 +0000
Message-ID: <429719.patch.f0c791e51041@nixpkgs.nixlore.dev>
In-Reply-To: <429719@nixpkgs.nixlore.dev>
References: <429719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429719/commits/f0c791e5104197c03181d8328fe6b7c1e920037f
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/24.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
index 4f0b8a178981..680a9ff4b088 100644
--- a/pkgs/tools/security/gnupg/24.nix
+++ b/pkgs/tools/security/gnupg/24.nix
@@ -21,6 +21,7 @@
   readline,
   sqlite,
   zlib,
+  openssh,
   enableMinimal ? false,
   withPcsc ? !enableMinimal,
   pcsclite,
@@ -145,6 +146,8 @@ stdenv.mkDerivation rec {
   configureFlags =
     [
       "--sysconfdir=/etc"
+      # Needed for large RSA key support (patch 0033)
+      "--enable-large-secmem"
       "--with-libgpg-error-prefix=${libgpg-error.dev}"
       "--with-libgcrypt-prefix=${libgcrypt.dev}"
       "--with-libassuan-prefix=${libassuan.dev}"
@@ -180,6 +183,12 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  nativeCheckInputs = [
+    # A test would be skipped without SSH
+    openssh
+  ];
+  doCheck = !enableMinimal;
+
   passthru.tests = nixosTests.gnupg;
 
   meta = with lib; {
