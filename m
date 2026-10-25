From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: do not skip packages with excluded transitive imports
Date: Sun, 25 Oct 2026 14:14:45 +0000
Message-ID: <578530.rc4371133773@nixpkgs.nixlore.dev>
In-Reply-To: <578530.r5643622808@nixpkgs.nixlore.dev>
References: <578530@nixpkgs.nixlore.dev> <578530.r5643622808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578530#discussion_r4371133773
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vuls/package.nix b/pkgs/by-name/vu/vuls/package.nix
> @@ -18,13 +18,22 @@ buildGoModule (finalAttrs: {
> [...]
>      "-X=github.com/future-architect/vuls/config.Revision=${finalAttrs.src.rev}-1970-01-01T00:00:00Z"
>    ];
>  
> +  # Upstream builds `cmd/scanner` with the `scanner` build tag as `vuls-scanner`.
> +  excludedPackages = [ "cmd/scanner" ];
> +
> +  # The test needs network access.
> +  checkFlags = [ "-skip=^TestAnalyzeLibrary_PomOnline$" ];

If this is relevant to all platforms, are you fising here a general build failure? Maybe it ought to be in a separate commit.
