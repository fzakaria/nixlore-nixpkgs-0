From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchItchIo: fix SSL error and improve missing envvar message
Date: Tue, 10 Mar 2026 16:12:12 +0000
Message-ID: <498540.rc2912884161@nixpkgs.nixlore.dev>
In-Reply-To: <498540.rc2912449763@nixpkgs.nixlore.dev>
References: <498540@nixpkgs.nixlore.dev> <498540.rc2912449763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498540#discussion_r2912884161
X-GitHub-Login: EpicEric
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

I see! It wasn't clear that the envvar has to be set for the Nix daemon directly instead of the command. I think it's worth adjusting the abort message to make it clearer.
