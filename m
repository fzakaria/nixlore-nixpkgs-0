From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: Add versionCheckHook
Date: Mon, 24 Nov 2025 19:04:38 +0000
Message-ID: <464626.rc2557387061@nixpkgs.nixlore.dev>
In-Reply-To: <464626.patch.bf9f78f87ddb@nixpkgs.nixlore.dev>
References: <464626@nixpkgs.nixlore.dev> <464626.patch.bf9f78f87ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464626#discussion_r2557387061
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
> @@ -75,18 +75,22 @@ buildGo125Module {
> [...]
> +  ];
> +  versionCheckKeepEnvironment = [ "HOME" ];
> +  doInstallCheck = true;
> +
>    meta = {
>      homepage = "https://caddyserver.com";
>      description = "Fast and extensible multi-platform HTTP/1-2-3 web server with automatic HTTPS";
> +    changelog = "https://github.com/caddyserver/caddy/releases/tag/v${finalAttrs.version}";

i've heard (not sure and i can't find the source) from multiple other prs that `changelog` should point to a plaintext file
