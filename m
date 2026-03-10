From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchItchIo: fix SSL error and improve missing envvar message
Date: Tue, 10 Mar 2026 16:17:14 +0000
Message-ID: <498540.rc2912914825@nixpkgs.nixlore.dev>
In-Reply-To: <498540.rc2912449763@nixpkgs.nixlore.dev>
References: <498540@nixpkgs.nixlore.dev> <498540.rc2912449763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498540#discussion_r2912914825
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

I see. Maybe add `(nix-daemon in multi user mode)` in the abort message in the Python code.
