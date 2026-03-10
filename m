From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchItchIo: fix SSL error and improve missing envvar message
Date: Tue, 10 Mar 2026 15:57:10 +0000
Message-ID: <498540.rc2912790544@nixpkgs.nixlore.dev>
In-Reply-To: <498540.patch.4d2546fc4655@nixpkgs.nixlore.dev>
References: <498540@nixpkgs.nixlore.dev> <498540.patch.4d2546fc4655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498540#discussion_r2912790544
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchitchio/default.nix b/pkgs/build-support/fetchitchio/default.nix
> @@ -102,6 +107,8 @@ lib.extendMkDerivation {
>            ]
>            ++ impureEnvVars;
>  
> +        "${apiKeyVar}" = builtins.getEnv apiKeyVar;

This leaks secrets into the nix store.
