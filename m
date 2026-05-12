From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/starship: respect pre-set STARSHIP_CONFIG env variable
Date: Tue, 12 May 2026 08:47:22 +0000
Message-ID: <519081.rc3224982813@nixpkgs.nixlore.dev>
In-Reply-To: <519081.rc3224818318@nixpkgs.nixlore.dev>
References: <519081@nixpkgs.nixlore.dev> <519081.rc3224818318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519081#discussion_r3224982813
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/starship.nix b/nixos/modules/programs/starship.nix
> @@ -116,7 +116,7 @@ in
>          # config file.  starship appears to use a hardcoded config location
>          # rather than one inside an XDG folder:
>          # https://github.com/starship/starship/blob/686bda1706e5b409129e6694639477a0f8a3f01b/src/configure.rs#L651
> -        if [[ ! -f "$HOME/.config/starship.toml" ]]; then
> +        if [[ ! -f "$${STARSHIP_CONFIG:-$HOME/.config/starship.toml}" ]]; then

Oh, right. I didn't know you could escape a string interpolation with another `$` character. I'm used to the `''$` syntax.
