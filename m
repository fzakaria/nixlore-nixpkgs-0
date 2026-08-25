From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.escapeShellArg: handle paths
Date: Tue, 25 Aug 2026 00:02:36 +0000
Message-ID: <556219.rc3848441142@nixpkgs.nixlore.dev>
In-Reply-To: <556219.rc3848305750@nixpkgs.nixlore.dev>
References: <556219@nixpkgs.nixlore.dev> <556219.rc3848305750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556219#discussion_r3848441142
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

Given the prevalence of flakes, I think having no default would be a *really* bad UX. Generally speaking, code evaluated from a flake should do the same thing as code evaluated from a non-store directory, in my opinion. That's why I suggested what I did.
