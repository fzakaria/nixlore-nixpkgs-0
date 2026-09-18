From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-doc: fix unpatched shebang, modernize
Date: Fri, 18 Sep 2026 17:01:07 +0000
Message-ID: <564567.rc4048865554@nixpkgs.nixlore.dev>
In-Reply-To: <564567.rc4047001945@nixpkgs.nixlore.dev>
References: <564567@nixpkgs.nixlore.dev> <564567.rc4047001945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564567#discussion_r4048865554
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

Actually, I do have a strong opinion on this :)
https://github.com/NixOS/nixpkgs/pull/564599 / https://github.com/NixOS/nixpkgs/pull/564645

This pattern existed for dozens out of literally thousands of Python packages, so I really think it's best to just eliminate this to reduce confusion and set a good example.
