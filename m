From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/{shoko,shoko-webui}: fix to only use stable versions; nixos/shoko: fix linkFarm
Date: Fri, 09 Jan 2026 11:25:03 +0000
Message-ID: <476922.rc2675826900@nixpkgs.nixlore.dev>
In-Reply-To: <476922.rc2675405080@nixpkgs.nixlore.dev>
References: <476922@nixpkgs.nixlore.dev> <476922.rc2675405080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476922#discussion_r2675826900
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shoko/package.nix b/pkgs/by-name/sh/shoko/package.nix
> @@ -38,7 +40,17 @@ buildDotnetModule (finalAttrs: {
> [...]
> +        extraArgs = [
> +          "--version-regex"
> +          ''v([0-9]+\.[0-9]+\.[0-9]+).*''
> +          "--src-only"
> +        ];
> +      })
> +      finalAttrs.passthru.fetch-deps
> +    ];

I downgraded to 5.0.0 and run this update script, seems to work well:
```nix
    updateScript = nix-update-script {
      extraArgs = [
        "--version-regex"
        ''v([0-9]+\.[0-9]+\.[0-9]+)''
      ];
    };
```
