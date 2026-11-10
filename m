From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fnox: fix build with system aws-lc and sqlcipher
Date: Tue, 10 Nov 2026 15:41:08 +0000
Message-ID: <586190.patch.8d9394fa39d5@nixpkgs.nixlore.dev>
In-Reply-To: <586190@nixpkgs.nixlore.dev>
References: <586190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586190/commits/8d9394fa39d555e8711346f23f2677ff89f3b249
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fn/fnox/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fn/fnox/package.nix b/pkgs/by-name/fn/fnox/package.nix
index 0a3ac6c3609c..1750f9cc746c 100644
--- a/pkgs/by-name/fn/fnox/package.nix
+++ b/pkgs/by-name/fn/fnox/package.nix
@@ -5,7 +5,9 @@
   rustPlatform,
   perl,
   pkg-config,
+  aws-lc,
   openssl,
+  sqlcipher,
   dbus,
   udev,
   cacert,
@@ -35,7 +37,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     openssl
+    sqlcipher
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     dbus
