From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-gamble: 2.14.2 -> 2.14.4
Date: Sun, 24 May 2026 11:02:11 +0000
Message-ID: <523453.rc3294308432@nixpkgs.nixlore.dev>
In-Reply-To: <523453.patch.d855cc16b5eb@nixpkgs.nixlore.dev>
References: <523453@nixpkgs.nixlore.dev> <523453.patch.d855cc16b5eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523453#discussion_r3294308432
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-gamble/package.nix b/pkgs/by-name/gi/git-gamble/package.nix
> @@ -21,23 +22,27 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    gitMinimal
> +    bash
> +  ];
>    preCheck = ''
> -    patchShebangs tests/editor/fake_editor.sh
> +    patchShebangs \
> +      ./tests/editor/fake_editor.sh \
> +      ./.config/git/hooks/*.sh

Are those copied into git repos? If so we could not patch them as they are probably not being updated and the old bash come be garbage collected.
