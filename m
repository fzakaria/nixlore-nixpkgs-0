From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalingo: add completions for bash and zsh
Date: Fri, 19 Sep 2025 09:11:18 +0000
Message-ID: <443997.rc2362267340@nixpkgs.nixlore.dev>
In-Reply-To: <443997.rc2360189627@nixpkgs.nixlore.dev>
References: <443997@nixpkgs.nixlore.dev> <443997.rc2360189627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443997#discussion_r2362267340
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalingo/package.nix b/pkgs/by-name/sc/scalingo/package.nix
> @@ -21,8 +22,12 @@ buildGoModule rec {
> [...]
>    '';
>  
> +  nativeBuildInputs = [ installShellFiles ];
>    postInstall = ''
>      rm $out/bin/dists
> +    installShellCompletion --cmd scalingo \
> +     --bash cmd/autocomplete/scripts/scalingo_complete.bash \
> +     --zsh cmd/autocomplete/scripts/scalingo_complete.zsh

no, the safeguard is only necessary when you want to generate completions from the compiled program, but in this case they are already provided in the source
