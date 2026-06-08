From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: enable __structuredAttrs
Date: Mon, 08 Jun 2026 02:22:35 +0000
Message-ID: <528753.rc3370542792@nixpkgs.nixlore.dev>
In-Reply-To: <528753.patch.bb6913c30411@nixpkgs.nixlore.dev>
References: <528753@nixpkgs.nixlore.dev> <528753.patch.bb6913c30411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528753#discussion_r3370542792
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
> +  strictDeps = true;

`strictDeps` also needs to change `sigtool`.

(To fix Emacs 30 on darwin, I end up also enabling `strictDeps` in #529355.  What about handling `strictDeps` there?)
