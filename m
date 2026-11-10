From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] legba: fix build with system sqlite and zstd
Date: Tue, 10 Nov 2026 16:57:08 +0000
Message-ID: <586255.patch.6392f88e8f21@nixpkgs.nixlore.dev>
In-Reply-To: <586255@nixpkgs.nixlore.dev>
References: <586255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586255/commits/6392f88e8f2136112265e5353b4a087f51a52689
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/legba/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/le/legba/package.nix b/pkgs/by-name/le/legba/package.nix
index e5728e7bc4be..3573bcd479ab 100644
--- a/pkgs/by-name/le/legba/package.nix
+++ b/pkgs/by-name/le/legba/package.nix
@@ -6,6 +6,8 @@
   pkg-config,
   openssl,
   samba,
+  sqlite,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -28,6 +30,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     openssl.dev
     samba
+    sqlite
+    zstd
   ];
 
   # Paho C test fails due to permission issue
