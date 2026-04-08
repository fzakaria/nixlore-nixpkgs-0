From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importNpmLock: handle commit in resolved git url
Date: Wed, 08 Apr 2026 16:16:33 +0000
Message-ID: <501077.rc3052695706@nixpkgs.nixlore.dev>
In-Reply-To: <501077.rc2955018204@nixpkgs.nixlore.dev>
References: <501077@nixpkgs.nixlore.dev> <501077.rc2955018204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501077#discussion_r3052695706
X-GitHub-Login: adisbladis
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

Tbh I'm also not sure how this ever worked.
I'm sure I've used private dependencies before.

Either way thanks for the fix :)
