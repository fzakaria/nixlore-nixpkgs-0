From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixtamal:_1.6.0_=E2=86=92_1.7.0?=
Date: Mon, 15 Jun 2026 18:40:18 +0000
Message-ID: <531970.rc3415745194@nixpkgs.nixlore.dev>
In-Reply-To: <531970.patch.b1c5eac91be8@nixpkgs.nixlore.dev>
References: <531970@nixpkgs.nixlore.dev> <531970.patch.b1c5eac91be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531970#discussion_r3415745194
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixtamal/package.nix b/pkgs/by-name/ni/nixtamal/package.nix
> @@ -90,39 +92,53 @@ ocamlPackages.buildDunePackage (finalAttrs: {
> [...]
> +        tmp="$(mktemp nixtamal-bash-completions.XXXXXXXXXX)"
> +        cmdliner tool-completion --standalone-completion bash nixtamal > "$tmp"
> +        installShellCompletion --bash --cmd nixtamal "$tmp"
> +        tmp="$(mktemp nixtamal-zsh-completions.XXXXXXXXXX)"
> +        cmdliner tool-completion --standalone-completion zsh nixtamal > "$tmp"
> +        substituteInPlace "$tmp" --replace-fail "_nixtamal_cmdliner" "_nixtamal"
> +        installShellCompletion --zsh --cmd nixtamal "$tmp"
> +        installShellCompletion --fish --cmd nixtamal script/completion.fish

Since this will only ever be built in a sandbox you should be able to just say mkdir -p $TMP/bash-completions and so forth
