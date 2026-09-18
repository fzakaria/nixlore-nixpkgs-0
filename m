From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-doc: fix unpatched shebang, modernize
Date: Fri, 18 Sep 2026 13:35:31 +0000
Message-ID: <564567.rc4047198092@nixpkgs.nixlore.dev>
In-Reply-To: <564567.rc4047001945@nixpkgs.nixlore.dev>
References: <564567@nixpkgs.nixlore.dev> <564567.rc4047001945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564567#discussion_r4047198092
X-GitHub-Login: SFrijters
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

I don't think so, this is not done in general for Python packages, the fact that the `buildPython*` functions enable this automatically is [documented in the manual](https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-strictDeps), and in the future this will (hopefully) be the default everywhere so it would be stripped eventually anyway.

That said, if this is a blocker to get the fix in I'll restore it.
