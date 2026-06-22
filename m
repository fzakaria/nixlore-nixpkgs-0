From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.ghostel: fix build on darwin
Date: Mon, 22 Jun 2026 12:13:07 +0000
Message-ID: <534207.rc3452082787@nixpkgs.nixlore.dev>
In-Reply-To: <534207.patch.a820ef46e60e@nixpkgs.nixlore.dev>
References: <534207@nixpkgs.nixlore.dev> <534207.patch.a820ef46e60e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534207#discussion_r3452082787
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -47,6 +48,16 @@ let
>  
>      zigBuildFlags = finalAttrs.zigCheckFlags;
>  
> +    # FIXME do it unconditionally?
> +    # upstream issue: https://github.com/dakra/ghostel/issues/446
> +    postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''

```suggestion
    postPatch = ''
```
