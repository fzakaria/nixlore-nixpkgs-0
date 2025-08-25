From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.22.0 -> 0.23.0
Date: Mon, 25 Aug 2025 05:06:01 +0000
Message-ID: <435576.rc2297123507@nixpkgs.nixlore.dev>
In-Reply-To: <435576.rc2296873929@nixpkgs.nixlore.dev>
References: <435576@nixpkgs.nixlore.dev> <435576.rc2296873929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435576#discussion_r2297123507
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -7,70 +7,68 @@
> [...]
> -  ];
> +  buildInputs = [ openssl ];
>  
>    nativeCheckInputs = [ gitMinimal ];
>  
>    __darwinAllowLocalNetworking = true;
> -  env = {
> +  preCheck = ''

I think this is the cleaner solution, since these env variables are only needed for the check phase and not globally.
