From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.escapeShellArg: handle paths
Date: Mon, 24 Aug 2026 23:56:56 +0000
Message-ID: <556219.rc3848417980@nixpkgs.nixlore.dev>
In-Reply-To: <556219.rc3848305750@nixpkgs.nixlore.dev>
References: <556219@nixpkgs.nixlore.dev> <556219.rc3848305750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556219#discussion_r3848417980
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -1217,7 +1219,11 @@ rec {
> [...]
>      arg:
>      let
> -      string = toString arg;
> +      string =
> +        # Even a store path can need escaping; as an extreme example, though
> +        # it is deeply unwise, a store path prefix can contain any non-null
> +        # character.
> +        if isPath arg && !lib.path.hasStorePathPrefix arg then "${arg}" else toString arg;

Hmm. It's not obvious to me which is the better default. A path used in a build script probably should reference the original source; a path used in a script that ends up in the output probably should do the copy (unless, as you say, it's exactly a store object).

I wonder if passing a path value with a store path prefix should be an error, and callers can opt into one or the other behavior with `toString` or `"${...}"` on the input.
