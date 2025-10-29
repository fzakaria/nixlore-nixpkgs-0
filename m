From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] importNpmLock: fix handling of git url
Date: Wed, 29 Oct 2025 15:15:59 +0000
Message-ID: <456663.rc2473738090@nixpkgs.nixlore.dev>
In-Reply-To: <456663.patch.d4802f3e686a@nixpkgs.nixlore.dev>
References: <456663@nixpkgs.nixlore.dev> <456663.patch.d4802f3e686a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456663#discussion_r2473738090
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
> @@ -52,12 +52,21 @@ let
> [...]
> -                {
> -                  url = module.resolved;
> -                }
> -                // fetcherOpts
> -              ))
> +              (
> +                let
> +                  # Split git URL and commit hash (e.g., "git+ssh://...#hash")

I think it's possible to do this as part of the match above.

Something like this:
```
urlParts = match "(.+)://([^#]+)#?(.+)?" module.resolved
scheme = elemAt urlParts 0;
isGit = lib.hasPrefix "git" scheme;
rev = elemAt urlParts 2;
hasRev = rev != null;
```
