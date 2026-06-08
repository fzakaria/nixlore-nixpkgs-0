From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: enable strictDeps
Date: Mon, 08 Jun 2026 03:16:58 +0000
Message-ID: <529355.rc3370653403@nixpkgs.nixlore.dev>
In-Reply-To: <529355.rc3370638176@nixpkgs.nixlore.dev>
References: <529355@nixpkgs.nixlore.dev> <529355.rc3370638176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529355#discussion_r3370653403
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -238,6 +238,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ""
>    ];
>  
> +  strictDeps = true;

These two attrs are really not related.  It is perfect fine to enable them in two PRs so that they can be reviewed separately.  PRs with small scopes are easier to view and merge.

Not handling `__structuredAttrs` here can make it focus on fix Emacs 30 on darwin.  Yeah, I know there is already an unrelated trivial commit removing `gettext`, but enabling `__structuredAttrs` is not trivial.

That being said, I am also fine with enabling `__structuredAttrs` here and do some check.
