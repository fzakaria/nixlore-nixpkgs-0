From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: set meta.pkgConfigModules
Date: Sun, 24 Aug 2025 20:13:04 +0000
Message-ID: <436468.rc2296792084@nixpkgs.nixlore.dev>
In-Reply-To: <436468.rc2296679493@nixpkgs.nixlore.dev>
References: <436468@nixpkgs.nixlore.dev> <436468.rc2296679493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436468#discussion_r2296792084
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libwebp/package.nix b/pkgs/by-name/li/libwebp/package.nix
> @@ -79,6 +81,7 @@ stdenv.mkDerivation rec {
>        ;
>      inherit (python3.pkgs) pillow imread;
>      haskell-webp = haskellPackages.webp;
> +    pkg-config = testers.hasPkgConfigModules { package = libwebp; };

I would like to avoid refactoring the expression since adding `finalAttrs` introduces even more bikeshedding questions which I don't really have the patience for. The upside is not really that big as well since it is relatively unlikely the test would be executed in practice since no attribute actually exposes `libwebp.override { libwebpmuxSupport = false; }`. I had the following downstream, but didn't bother committing it:

```diff
diff --git a/pkgs/by-name/li/libwebp/package.nix b/pkgs/by-name/li/libwebp/package.nix
index b814308b8ae0..933c0c8c4ca9 100644
--- a/pkgs/by-name/li/libwebp/package.nix
+++ b/pkgs/by-name/li/libwebp/package.nix
@@ -82,6 +82,14 @@ stdenv.mkDerivation rec {
     inherit (python3.pkgs) pillow imread;
     haskell-webp = haskellPackages.webp;
     pkg-config = testers.hasPkgConfigModules { package = libwebp; };
+    minimal-libwebp = libwebp.override {
+      pngSupport = false;
+      jpegSupport = false;
+      tiffSupport = false;
+      gifSupport = false;
+      libwebpmuxSupport = false;
+    };
+    minimal-pkg-config = testers.hasPkgConfigModules { package = passthru.tests.minimal-libwebp; };
   };
 
   meta = with lib; {
```
