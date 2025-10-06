From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.eaf-*: fix dependencies issue
Date: Mon, 06 Oct 2025 14:46:26 +0000
Message-ID: <449026.rc2406765806@nixpkgs.nixlore.dev>
In-Reply-To: <449026.patch.76c50f54769a@nixpkgs.nixlore.dev>
References: <449026@nixpkgs.nixlore.dev> <449026.patch.76c50f54769a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449026#discussion_r2406765806
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-git/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-git/default.nix
> @@ -37,6 +37,16 @@ melpaBuild (finalAttrs: {
>      npmHooks.npmConfigHook
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace eaf-git.el \
> +      --replace-fail "\"delta\"" \

These strings seems too generic to me.  I would use more specific strings.
