From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Wed, 10 Jun 2026 01:12:47 +0000
Message-ID: <501051.rc3384827127@nixpkgs.nixlore.dev>
In-Reply-To: <501051.patch.ca440e49083d@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.patch.ca440e49083d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3384827127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yamtrack/package.nix b/pkgs/by-name/ya/yamtrack/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +  installPhase =
> +    let
> +      makeWrapper = name: executable: args: ''
> +        makeWrapper ${executable} $out/bin/${name} \
> +          --chdir $out/lib/yamtrack \
> +          --set-default VERSION "v${finalAttrs.version} (nixpkgs)" \
> +          --add-flags "${args}"
> +      '';

A bit unusually, I would have done this with a for in bash loop, but alright for me.
