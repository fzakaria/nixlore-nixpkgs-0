From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typora: init darwin at 1.12.4; refactor
Date: Sun, 28 Dec 2025 05:14:45 +0000
Message-ID: <474329.rc2649484668@nixpkgs.nixlore.dev>
In-Reply-To: <474329.patch.952da3390828@nixpkgs.nixlore.dev>
References: <474329@nixpkgs.nixlore.dev> <474329.patch.952da3390828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474329#discussion_r2649484668
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typora/package.nix b/pkgs/by-name/ty/typora/package.nix
> @@ -1,162 +1,138 @@
> [...]
> +      runHook preInstall
>  
> -      # Read user flags if they exist
> -      if [ -f "$XDG_CONFIG_HOME/typora-flags.conf" ]; then
> -        TYPORA_USER_FLAGS="$(sed 's/#.*//' "$XDG_CONFIG_HOME/typora-flags.conf" | tr '\n' ' ')"
> -      fi
> +      mkdir -p $out/Applications
> +      cp -a Typora.app $out/Applications

There's a small problem: `mainProgram` won't be available. Usually you have to `makeBinaryWrapper $out/Applications/... $out/bin/typora`, but let's wait for people to test it first
