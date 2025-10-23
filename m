From: "hellodword" <hellodword@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.openssl
Date: Thu, 23 Oct 2025 14:35:50 +0000
Message-ID: <454902.c3437377594@nixpkgs.nixlore.dev>
In-Reply-To: <454902@nixpkgs.nixlore.dev>
References: <454902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454902#issuecomment-3437377594
X-GitHub-Login: hellodword
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openssl/openssl/issues/28679

fix from upstream:

```diff
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   buildPackages,
   perl,
   coreutils,
@@ -422,6 +423,11 @@ in
         else
           ./3.5/use-etc-ssl-certs.patch
       )
+    ] ++ lib.optionals stdenv.hostPlatform.isMinGW [
+      (fetchpatch {
+        url = "https://github.com/openssl/openssl/commit/af3a3f8205968f9e652efa7adf2a359f4eb9d9cc.patch";
+        hash = "sha256-vOihzJnkPApLm3PblqJE7Rbm6x+TS+T6ZD33kO/7gw0=";
+      })
     ];
 
     withDocs = true;
```
