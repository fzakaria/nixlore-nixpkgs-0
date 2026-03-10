From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2025.20260202 -> 2025-final
Date: Tue, 10 Mar 2026 18:49:41 +0000
Message-ID: <495954.rc2913769738@nixpkgs.nixlore.dev>
In-Reply-To: <495954.patch.aa491a7e8d0a@nixpkgs.nixlore.dev>
References: <495954@nixpkgs.nixlore.dev> <495954.patch.aa491a7e8d0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495954#discussion_r2913769738
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -684,24 +687,32 @@ rec {
> [...]
> +          hash = "sha256-unM6mfyq8MCajo8wtG/ksr4E6mQNK/A03gGIa9Fxeuc=";
> +        };
> +
> +        texContainer = texlive.pkgs.asymptote.tex;
> +        texdocContainer = texlive.pkgs.asymptote.texdoc;
> +
> +        preConfigure = ''
> +          substituteInPlace Makefile.in --replace-fail '/bin/ls' 'ls'

Had another look at this and managed to find what the issue is. You're overriding `preConfigure` here, which makes the `preConfigure` definition in [`asymptote/package.nix`](https://github.com/NixOS/nixpkgs/blob/ed6c38bce3eee7a7e7b870d52a72eb8370890e50/pkgs/by-name/as/asymptote/package.nix#L132) obsolete. Making sure the old `preConfigure` hook remains being called fixes the issue.

```suggestion
        preConfigure = ''
          ${prevAttrs.preConfigure}
          substituteInPlace Makefile.in --replace-fail '/bin/ls' 'ls'
```
