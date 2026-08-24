From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.escapeShellArg: handle paths
Date: Mon, 24 Aug 2026 23:31:16 +0000
Message-ID: <556219.rc3848305750@nixpkgs.nixlore.dev>
In-Reply-To: <556219.patch.c5ba1a0b3a2b@nixpkgs.nixlore.dev>
References: <556219@nixpkgs.nixlore.dev> <556219.patch.c5ba1a0b3a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556219#discussion_r3848305750
X-GitHub-Login: tejing1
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

This doesn't behave correctly when the path points to a file *inside* a store object. If the file is, for example, in a flake, it should be antiquoted so as to keep the entire flake from becoming a dependency. What you should really be testing for here is whether the path is exactly a store object, rather than just inside the nix store.
