From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: enable __structuredAttrs
Date: Sat, 06 Jun 2026 10:32:58 +0000
Message-ID: <528753.rc3367148987@nixpkgs.nixlore.dev>
In-Reply-To: <528753.patch.bb6913c30411@nixpkgs.nixlore.dev>
References: <528753@nixpkgs.nixlore.dev> <528753.patch.bb6913c30411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528753#discussion_r3367148987
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -488,6 +488,9 @@ stdenv.mkDerivation (finalAttrs: {
>      };
>    };
>  
> +  __structuredAttrs = true;
> +  __strictDeps = true;

```suggestion
  __structuredAttrs = true;
  strictDeps = true;
```

I would use `emacs: enable strictDeps and __structuredAttrs` as PR title.  At least, I would mention strictDeps and __structuredAttrs in the PR title.

In addition, I would enable each of them in a separated commit.  Probably, enabling each of them requires some other change in `make-emacs.nix`.

(BTW, we won't encounter that nixpkgs-vet error until we add `emacs32`)
