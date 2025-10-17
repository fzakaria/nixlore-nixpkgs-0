From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensoldat: unstable-2022-07-02 -> unstable-2024-04-21
Date: Fri, 17 Oct 2025 15:00:37 +0000
Message-ID: <452334.rc2440314812@nixpkgs.nixlore.dev>
In-Reply-To: <452334.patch.eb9864bdd0ff@nixpkgs.nixlore.dev>
References: <452334@nixpkgs.nixlore.dev> <452334.patch.eb9864bdd0ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452334#discussion_r2440314812
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensoldat/package.nix b/pkgs/by-name/op/opensoldat/package.nix
> @@ -84,20 +94,35 @@ stdenv.mkDerivation rec {
> [...]
>    # let them write their state and configuration files
>    # to $XDG_CONFIG_HOME/soldat/soldat{,server} unless
>    # the user specifies otherwise.
>    # TODO(@sternenseemann): rename config dir to opensoldat
>    postInstall = ''
> -    for p in $out/bin/soldatserver $out/bin/soldat; do
> +    for p in $out/bin/opensoldatserver $out/bin/opensoldat; do
>        configDir="\''${XDG_CONFIG_HOME:-\$HOME/.config}/soldat/$(basename "$p")"

I guess with this change a changelog entry would be helpful.

```suggestion
      configDir="\''${XDG_CONFIG_HOME:-\$HOME/.config}/opensoldat/$(basename "$p")"
```
