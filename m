From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.options: several small performance cleanups
Date: Sun, 10 May 2026 18:18:23 +0000
Message-ID: <517802.rc3215299987@nixpkgs.nixlore.dev>
In-Reply-To: <517802.rc3214857674@nixpkgs.nixlore.dev>
References: <517802@nixpkgs.nixlore.dev> <517802.rc3214857674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517802#discussion_r3215299987
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -498,26 +508,33 @@ rec {
> [...]
> -        else
> -          first
> -      ) (head defs) (tail defs)).value;
> +      let
> +        first = (head defs).value;
> +      in
> +      # Only fold to find the error if any of the values aren't equal
> +      if all (def: def.value == first) (tail defs) then

Like I said in my other message, won't these be equivalent? I assume `all` would exit early if any of the elementa returned false.
