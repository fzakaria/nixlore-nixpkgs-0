From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: added a method to exclude packages from TeX Live collections
Date: Mon, 25 May 2026 09:21:22 +0000
Message-ID: <523729.rc3297228371@nixpkgs.nixlore.dev>
In-Reply-To: <523729.rc3295263340@nixpkgs.nixlore.dev>
References: <523729@nixpkgs.nixlore.dev> <523729.rc3295263340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523729#discussion_r3297228371
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
> @@ -32,6 +32,20 @@ There is a TeX Live packaging that lives entirely under attribute `texlive`.
>    )
>    ```
>  
> +- To exclude a package from a collection, use

> I believe this is due to `builtins.genericClosure` always expanding the collection's dependency into the end of the list.

Cool, I thought `genericClosure` was depth-first, but it's breadth-first instead:
https://github.com/NixOS/nix/blob/62adee899a656516fc43c97782f102011e24e4ed/src/libexpr/primops.cc#L884
As you said, new elements always go to the *end* of the work set.

This means that `.withPackages` composes correctly, i.e. you can stack multiple calls to `.withPackages` and overrides will not get lost. That's very good.
