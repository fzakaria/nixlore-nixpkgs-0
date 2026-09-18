From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-doc: fix unpatched shebang, modernize
Date: Fri, 18 Sep 2026 19:44:37 +0000
Message-ID: <564567.rc4050166072@nixpkgs.nixlore.dev>
In-Reply-To: <564567.rc4047001945@nixpkgs.nixlore.dev>
References: <564567@nixpkgs.nixlore.dev> <564567.rc4047001945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564567#discussion_r4050166072
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtk-doc/package.nix b/pkgs/by-name/gt/gtk-doc/package.nix
> @@ -32,11 +33,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>  
>    postPatch = ''
>      substituteInPlace meson.build \
> -      --replace "pkg-config" "$PKG_CONFIG"
> +      --replace-fail "pkg-config" "$PKG_CONFIG"
>    '';
>  
> -  strictDeps = true;

I agree with @SFrijters. It's documented and setting it explicitly might cause confusion about `buildPython*` behavior.

In my experience from past reviews, most people who set it explicitly in these cases simply forgot or didn't know that the `mkDerivation`-like function they were using already set `strictDeps` for them, so this was never really a point of discussion. 🤔
