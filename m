From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: init at 0.34.4
Date: Fri, 14 Nov 2025 16:05:24 +0000
Message-ID: <455502.rc2528025316@nixpkgs.nixlore.dev>
In-Reply-To: <455502.rc2500460266@nixpkgs.nixlore.dev>
References: <455502@nixpkgs.nixlore.dev> <455502.rc2500460266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2528025316
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  nodejs = nodejs;
> +  nativeBuildInputs = [
> +    finalAttrs.nodejs
> +    yarn-berry
> +    yarn-berry.yarnBerryConfigHook
> +  ];
> +  buildInputs = [
> +    finalAttrs.nodejs

Does the executable call the `node` binary? Then we should patch in the path to it.
