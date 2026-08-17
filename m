From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Mon, 17 Aug 2026 20:32:42 +0000
Message-ID: <552262.rc3798600090@nixpkgs.nixlore.dev>
In-Reply-To: <552262.rc3797279387@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev> <552262.rc3797279387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3798600090
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/oh-my-pi/package.nix b/pkgs/by-name/oh/oh-my-pi/package.nix
> @@ -0,0 +1,240 @@
> [...]
> +  passthru.node_modules = stdenv.mkDerivation {
> +    pname = "oh-my-pi-node_modules";
> +    inherit (finalAttrs) version src;
> +
> +    impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
> +      "GIT_PROXY_COMMAND"
> +      "SOCKS_SERVER"
> +    ];

Actually you might be right and it might be preferable to not include that, I'm basically just copying the things I saw which mattered without knowing the true reason behind their inclusion or where the block should be applied, I'd be interested with the analysis from @SuperSandro2000
