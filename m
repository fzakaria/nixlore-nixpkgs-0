From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixtamal:_1.6.0_=E2=86=92_1.7.0?=
Date: Mon, 15 Jun 2026 17:42:05 +0000
Message-ID: <531970.rc3415409754@nixpkgs.nixlore.dev>
In-Reply-To: <531970.rc3414648694@nixpkgs.nixlore.dev>
References: <531970@nixpkgs.nixlore.dev> <531970.rc3414648694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531970#discussion_r3415409754
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
> @@ -90,39 +93,57 @@ ocamlPackages.buildDunePackage (finalAttrs: {
> [...]
> +        tmp="$(mktemp nixtamal-zsh-completions.XXXXXXXXXX)"
> +        ${cmdliner} tool-completion --standalone-completion zsh nixtamal > "$tmp"
> +        substituteInPlace "$tmp" --replace-fail "_nixtamal_cmdliner" "_nixtamal"
> +        installShellCompletion --zsh --cmd nixtamal "$tmp"
> +      ''}
> +      ${lib.optionalString withFishCompletion /* sh */ ''
> +        installShellCompletion --fish --cmd nixtamal script/completion.fish
> +      ''}

But technically you could get more fine-grained & output out of say Zsh completions which I won’t be using.
