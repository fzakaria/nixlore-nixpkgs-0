From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mtpaint: 3.50.01 -> 3.50.12, adopt
Date: Mon, 03 Nov 2025 17:30:30 +0000
Message-ID: <458153.r3412166454@nixpkgs.nixlore.dev>
In-Reply-To: <458153@nixpkgs.nixlore.dev>
References: <458153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458153#pullrequestreview-3412166454
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and runs on `aarch64-linux`.

You could modernize the package a bit by enabling parallel building and strict deps. The latter reveals a missing `gettext` in `nativeBuildInputs`.

Patch
```diff
diff --git a/pkgs/by-name/mt/mtpaint/package.nix b/pkgs/by-name/mt/mtpaint/package.nix
index e1b3eb7323a3..ab534d0220ed 100644
--- a/pkgs/by-name/mt/mtpaint/package.nix
+++ b/pkgs/by-name/mt/mtpaint/package.nix
@@ -12,6 +12,7 @@
   libtiff,
   openjpeg,
   gifsicle,
+  gettext,
 }:
 
 stdenv.mkDerivation {
@@ -25,7 +26,13 @@ stdenv.mkDerivation {
     hash = "sha256-W/MQZ1WqoVMzyEd60rbvA8yieesDc/xfKqbYGZumi2U=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+  ];
   buildInputs = [
     freetype
     giflib
```

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
