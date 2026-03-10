From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchItchIo: fix SSL error and improve missing envvar message
Date: Tue, 10 Mar 2026 15:07:19 +0000
Message-ID: <498540.rc2912449763@nixpkgs.nixlore.dev>
In-Reply-To: <498540.patch.4d2546fc4655@nixpkgs.nixlore.dev>
References: <498540@nixpkgs.nixlore.dev> <498540.patch.4d2546fc4655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498540#discussion_r2912449763
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchitchio/default.nix b/pkgs/build-support/fetchitchio/default.nix
> @@ -102,6 +107,8 @@ lib.extendMkDerivation {
>            ]
>            ++ impureEnvVars;
>  
> +        "${apiKeyVar}" = builtins.getEnv apiKeyVar;
> +

When using, you need to set the variable **for the Nix daemon**, not the `nix-build` command. I chose not to use `builtins.getEnv` here because that's also how `private = true;` works for `fetchFromGitHub`. I think we should discuss more about this because I honestly don't know why `fetchFromGitHub` did not use `builtins.getEnv`. I would only accept the change if the reason can be opposed. The original support for private GitHub repos was introduced in a very old commit b71b7ee by @shlevy.
