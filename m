From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numdiff: fix build with gcc15
Date: Sun, 03 May 2026 22:19:37 +0000
Message-ID: <516257.patch.2134ce40f1ed@nixpkgs.nixlore.dev>
In-Reply-To: <516257@nixpkgs.nixlore.dev>
References: <516257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516257/commits/2134ce40f1edf0affdd339c280777c1311e18315
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numdiff/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/nu/numdiff/package.nix b/pkgs/by-name/nu/numdiff/package.nix
index 0823780d7816..7173a23bc8ca 100644
--- a/pkgs/by-name/nu/numdiff/package.nix
+++ b/pkgs/by-name/nu/numdiff/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchDebianPatch,
   libintl,
 }:
 
@@ -14,6 +15,16 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1vzmjh8mhwwysn4x4m2vif7q2k8i19x8azq7pzmkwwj4g48lla47";
   };
 
+  patches = [
+    (fetchDebianPatch {
+      pname = "numdiff";
+      version = "5.9.0";
+      debianRevision = "2";
+      patch = "0005-gcc-15.patch";
+      hash = "sha256-+8pNiEfGuh/03LRCY6kuoIcPZ4fQOhNrD93ZW/mXxJw=";
+    })
+  ];
+
   buildInputs = [ libintl ];
 
   meta = {
