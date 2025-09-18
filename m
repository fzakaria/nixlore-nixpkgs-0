From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalingo: add completions for bash and zsh
Date: Thu, 18 Sep 2025 16:30:26 +0000
Message-ID: <443997.rc2360189627@nixpkgs.nixlore.dev>
In-Reply-To: <443997.patch.35cd82e03771@nixpkgs.nixlore.dev>
References: <443997@nixpkgs.nixlore.dev> <443997.patch.35cd82e03771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443997#discussion_r2360189627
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

```suggestion
  ''
  ++ lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd scalingo \
     --bash cmd/autocomplete/scripts/scalingo_complete.bash \
     --zsh cmd/autocomplete/scripts/scalingo_complete.zsh
```
checking for executability is useful for cross-compilation: https://nixos.org/manual/nixpkgs/unstable/#installshellfiles-installshellcompletion-exampleusage-guarded. without this safeguard, build will error, with it -- completion installation will just be skipped silently
