From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oterm: 0.14.7 -> 0.26.0 + shell completions
Date: Wed, 14 Oct 2026 17:31:01 +0000
Message-ID: <567684.rc4274114344@nixpkgs.nixlore.dev>
In-Reply-To: <567684.rc4273676030@nixpkgs.nixlore.dev>
References: <567684@nixpkgs.nixlore.dev> <567684.rc4273676030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567684#discussion_r4274114344
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/oterm/package.nix b/pkgs/by-name/ot/oterm/package.nix
> @@ -62,6 +97,19 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +  ];
> +
> +  preBuild = ''
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd oterm \

In my defense, I'm pretty sure at the time I added oterm completions in my fork (prior to the v25 bump), upstream only supported zsh completions, but that has now been fixed. Thanks for challenging!
