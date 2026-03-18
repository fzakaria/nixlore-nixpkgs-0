From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importNpmLock: handle commit in resolved git url
Date: Wed, 18 Mar 2026 17:16:34 +0000
Message-ID: <501077.rc2955018204@nixpkgs.nixlore.dev>
In-Reply-To: <501077.patch.d370f2f8789d@nixpkgs.nixlore.dev>
References: <501077@nixpkgs.nixlore.dev> <501077.patch.d370f2f8789d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501077#discussion_r2955018204
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
> @@ -52,9 +52,17 @@ let
> [...]
> +              let
> +                url = elemAt mUrl 1;
> +                urlParts = lib.splitString "#" url;
> +                commit = if builtins.length urlParts == 2 then elemAt urlParts 1 else null;
> +              in
>                (fetchGit (
>                  {
> -                  url = module.resolved;

I'm actually not sure how this ever worked, as a bunch of npm versions I tried always produced a `#`-bearing URL as `resolved` for Git dependencies.
