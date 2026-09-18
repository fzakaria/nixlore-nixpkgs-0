From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-doc: fix unpatched shebang, modernize
Date: Fri, 18 Sep 2026 13:09:36 +0000
Message-ID: <564567.rc4047001945@nixpkgs.nixlore.dev>
In-Reply-To: <564567.patch.26c3ff7b213a@nixpkgs.nixlore.dev>
References: <564567@nixpkgs.nixlore.dev> <564567.patch.26c3ff7b213a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564567#discussion_r4047001945
X-GitHub-Login: theCapypara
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

Why did you remove `strictDeps`?

edit: saw your commit message, I think it's probably still good practice to set it explicitly?
