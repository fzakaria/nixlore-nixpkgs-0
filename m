From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mindwtr: init at 1.1.0
Date: Sun, 26 Jul 2026 18:58:46 +0000
Message-ID: <545524.rc3653197533@nixpkgs.nixlore.dev>
In-Reply-To: <545524.patch.22b4b655a929@nixpkgs.nixlore.dev>
References: <545524@nixpkgs.nixlore.dev> <545524.patch.22b4b655a929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545524#discussion_r3653197533
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mindwtr/package.nix b/pkgs/by-name/mi/mindwtr/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +    dontConfigure = true;
> +
> +    impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
> +      "GIT_PROXY_COMMAND"
> +      "SOCKS_SERVER"
> +    ];
> +
> +    buildPhase = ''

Add hook calls to the `buildPhase` and `installPhase`. E.g. `buildPhase` should start with `runHook preBuild` and end with `runHook postBuild`. See: https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases
