From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib: remove assertMsg, throwIf, and throwIfNot usage
Date: Sun, 31 May 2026 20:23:30 +0000
Message-ID: <524523.rc3330879293@nixpkgs.nixlore.dev>
In-Reply-To: <524523.rc3330480970@nixpkgs.nixlore.dev>
References: <524523@nixpkgs.nixlore.dev> <524523.rc3330480970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524523#discussion_r3330879293
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/gvariant.nix b/lib/gvariant.nix
> @@ -191,10 +191,14 @@ rec {
> [...]
>      let
> -      vs = map mkValue (if elems == [ ] then throw "Please create empty array with mkEmptyArray." else elems);
> -      elemType = lib.throwIfNot (lib.all (t: (head vs).type == t) (
> -        map (v: v.type) vs
> -      )) "Elements in a list should have same type." (head vs).type;
> +      vs = map mkValue (
> +        if elems == [ ] then throw "Please create empty array with mkEmptyArray." else elems
> +      );

Good catch - formatting was missing from a previous commit.
