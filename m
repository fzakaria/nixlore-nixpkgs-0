From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easycrypt,easycrypt-runtest: migrate to by-name, add ? overrides
Date: Wed, 01 Apr 2026 16:19:09 +0000
Message-ID: <493045.rc3023151749@nixpkgs.nixlore.dev>
In-Reply-To: <493045.rc3023137464@nixpkgs.nixlore.dev>
References: <493045@nixpkgs.nixlore.dev> <493045.rc3023137464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493045#discussion_r3023151749
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easycrypt/package.nix b/pkgs/by-name/ea/easycrypt/package.nix
> @@ -5,10 +5,22 @@
> [...]
>    ocamlPackages,
>    dune,
> -  why3,
>    python3,
> +  why3,
> +  why3IdeSupport ? false,
> +  why3Coq ? null,
> +  why3Flocq ? null,

Or even better, put `why3'` as a parameter (with a better name, say `customWhy3`), so that the caller needs to override a single one.
