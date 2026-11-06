From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: 1.15.13 -> 1.15.16
Date: Fri, 06 Nov 2026 22:09:40 +0000
Message-ID: <584169.rc4498146103@nixpkgs.nixlore.dev>
In-Reply-To: <584169.rc4497988170@nixpkgs.nixlore.dev>
References: <584169@nixpkgs.nixlore.dev> <584169.rc4497988170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584169#discussion_r4498146103
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
> @@ -22,32 +22,23 @@ let
> [...]
> -      --replace-fail '"@types/react": "18.3.1"' '"@types/react": "19.1.0"'
> -  '';
> -
>    pnpmDeps = fetchPnpmDeps {
>      inherit (finalAttrs)
>        pname
>        src
> -      patches

It's preferred and safe to remove it, it should cause a build failure if pnpm lockfile patches are not passed to `fetchPnpmDeps`, so won't be forgotten by mistake.
