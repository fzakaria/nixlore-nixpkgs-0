From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmer: 5.0.4 -> 6.0.1
Date: Mon, 17 Nov 2025 18:01:23 +0000
Message-ID: <433805.c3543216694@nixpkgs.nixlore.dev>
In-Reply-To: <433805@nixpkgs.nixlore.dev>
References: <433805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433805#issuecomment-3543216694
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the concern was that wasmer has been failing to build for a while: https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.wasmer.x86_64-linux

Wasmer 6.10 released on Oct 8: https://github.com/wasmerio/wasmer/releases/tag/v6.1.0
here's a patch for it (as well as for using finalAttrs)
```patch
diff --git a/pkgs/by-name/wa/wasmer/package.nix b/pkgs/by-name/wa/wasmer/package.nix
index 643a116fdfa9..961598e4ed73 100644
--- a/pkgs/by-name/wa/wasmer/package.nix
+++ b/pkgs/by-name/wa/wasmer/package.nix
@@ -12,20 +12,20 @@
     stdenv.hostPlatform.isLinux || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64),
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "wasmer";
-  version = "6.0.1";
+  version = "6.1.0";
 
   src = fetchFromGitHub {
     owner = "wasmerio";
     repo = "wasmer";
-    tag = "v${version}";
-    hash = "sha256-nw/4hcEDkAabcpatVBRozxvVLzYOKbj3ylrGeQtNzMQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9WxYLmSe8a/tCXUhCDNXm4q8HDdmHmfJhuk1CAhIBFk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
-    hash = "sha256-Nui8KxDk4+sqcmzeoZ6hGRb9Ux71+Nckz8seqq07cdE=";
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-QAYNbvRurIzZ/nG/LHecDcZk/MZDqj8FjpYr9A5lDxM=";
   };
 
   nativeBuildInputs = [
@@ -75,4 +75,4 @@ stdenv.mkDerivation rec {
       nickcao
     ];
   };
-}
+})
```

managed to build it locally, and I think this would count as a ZHF fix now?
