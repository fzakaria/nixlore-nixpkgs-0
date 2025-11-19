From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {swt,tuxguitar}: several small fixes
Date: Wed, 19 Nov 2025 10:55:50 +0000
Message-ID: <462254.c3552061351@nixpkgs.nixlore.dev>
In-Reply-To: <462254@nixpkgs.nixlore.dev>
References: <462254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462254#issuecomment-3552061351
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > From some reason the `x86_64-darwin` swt build still doesn't work, although the hash seems to be correct, so I marked it as broken.
> 
> I think the hash might be incorrect as aarch64-darwin had the same error when hash was incorrect

That's what I thought too, but with this uncommitted diff:

```diff
diff --git i/pkgs/by-name/sw/swt/package.nix w/pkgs/by-name/sw/swt/package.nix
index 2d349cc61e43..5710c6ef82ef 100644
--- i/pkgs/by-name/sw/swt/package.nix
+++ w/pkgs/by-name/sw/swt/package.nix
@@ -22,8 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
     # Note: This may look like an error but the content of the src.zip is in fact
     # equal on all linux systems as well as all darwin systems. Even though each
     # of these zip archives themselves contains a different hash.
-    x86_64-linux.platform = "gtk-linux-x86_64";
-    x86_64-linux.hash = "sha256-aEpPHn55QuK1kgUaEtDANztCJ2tTPZhK5yo72BojmQw=";
+    x86_64-linux.platform = "cocoa-macosx-x86_64";
+    x86_64-linux.hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     aarch64-linux.platform = "gtk-linux-aarch64";
     aarch64-linux.hash = "sha256-aEpPHn55QuK1kgUaEtDANztCJ2tTPZhK5yo72BojmQw=";
     ppc64le-linux.platform = "gtk-linux-ppc64le";
```

I ran on `x86_64-linux`:

```
nix build -Lf. swt.src
```

And got:

```
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-B2eqUvXXRDW8wRswhtpgP1sMyBHAaS9gvrj13jlwup8=
```

Which is the same hash that's written now.
