From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/{shoko,shoko-webui}: fix to only use stable versions; nixos/shoko: fix linkFarm
Date: Sat, 10 Jan 2026 03:13:04 +0000
Message-ID: <476922.rc2678270193@nixpkgs.nixlore.dev>
In-Reply-To: <476922.rc2675405080@nixpkgs.nixlore.dev>
References: <476922@nixpkgs.nixlore.dev> <476922.rc2675405080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476922#discussion_r2678270193
X-GitHub-Login: nanoyaki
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

Hey, thanks for reviewing! I didn't know `nix-update-script` also updated the dotnet dependencies, haha. Just an old habit of mine to add it to the update script. Will push the fix soon!
