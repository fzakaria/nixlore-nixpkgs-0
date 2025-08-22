From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] moar: 1.33.0 -> 2.6.1, rename to moor, modernize
Date: Fri, 22 Aug 2025 04:16:13 +0000
Message-ID: <435670.rc2292647974@nixpkgs.nixlore.dev>
In-Reply-To: <435670.rc2292620459@nixpkgs.nixlore.dev>
References: <435670@nixpkgs.nixlore.dev> <435670.rc2292620459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435670#discussion_r2292647974
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moor/package.nix b/pkgs/by-name/mo/moor/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  doInstallCheck = true;
> +
> +  postInstall = ''
> +    installManPage ./moor.1
> +  '';
> +
> +  passthru = {
> +    tests.cross-aarch64 = pkgsCross.aarch64-multiplatform.moor;

This is the first time I'm really hearing of that

I'm not exactly sure *why* we shouldn't either. There's the evaluation performance penalty obviously, but this is only being run in OfBorg for one package. I believe that should be fine?

I'd also question how else we're supposed to ensure cross builds for packages still work without `pkgsCross`. Even in the code that was finally merged with that PR for example, `nixosTests.wine` [still uses it](https://github.com/NixOS/nixpkgs/blob/185acc48e87bc64c59926668f13c3ba62e48c564/nixos/tests/wine.nix#L18-L19). Cross build regressions are *super* common in PRs, so this would definitely be a hole that needs to be filled

If there's something I'm missing here and this is a bigger issue, I'd really recommend documenting it @Ericson2314
