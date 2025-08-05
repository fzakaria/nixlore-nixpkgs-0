From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srcOnly: add warning for usage with non-stdenv derivations
Date: Tue, 05 Aug 2025 19:57:49 +0000
Message-ID: <431189.r3089545272@nixpkgs.nixlore.dev>
In-Reply-To: <431189@nixpkgs.nixlore.dev>
References: <431189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431189#pullrequestreview-3089545272
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was worried about this case:

```diff
--- i/pkgs/by-name/he/hello/package.nix
+++ w/pkgs/by-name/he/hello/package.nix
@@ -7,6 +7,7 @@
   testers,
   versionCheckHook,
   hello,
+  srcOnly,
 }:

 stdenv.mkDerivation (finalAttrs: {
@@ -18,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-WpqZbcKSzCTc9BHO6H6S9qrluNE72caBm0x6nc4IGKs=";
   };

+  passthru.srcPackage = srcOnly finalAttrs.finalPackage;
+
   # The GNU Hello `configure` script detects how to link libiconv but fails to actually make use of that.
   # Unfortunately, this cannot be a patch to `Makefile.am` because `autoreconfHook` causes a gettext
   # infrastructure mismatch error when trying to build `hello`.
```

But building `hello.srcPackage` shows that no error triggers.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
