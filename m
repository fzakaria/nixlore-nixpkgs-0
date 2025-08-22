From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: cleanup after bump of minver
Date: Fri, 22 Aug 2025 17:27:30 +0000
Message-ID: <433101.rc2294274515@nixpkgs.nixlore.dev>
In-Reply-To: <433101.rc2294244606@nixpkgs.nixlore.dev>
References: <433101@nixpkgs.nixlore.dev> <433101.rc2294244606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433101#discussion_r2294274515
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -285,18 +285,9 @@ rec {
> [...]
> -            else if !isFunction fn then
> -              toString (lib.filesystem.resolveDefaultNix fn)
> -            else
> -              "<unknown location>";
>          in
>          "Function called without required argument \"${arg}\" at "
> -        + "${loc'}${prettySuggestions (getSuggestions arg)}";
> +        + "${loc.file}:${loc.line}${prettySuggestions (getSuggestions arg)}";

Looks like we just missed that it still needs `toString`. I'll open a PR
