From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: added a method to exclude packages from TeX Live collections
Date: Sun, 24 May 2026 21:12:58 +0000
Message-ID: <523729.rc3295311382@nixpkgs.nixlore.dev>
In-Reply-To: <523729.rc3295263340@nixpkgs.nixlore.dev>
References: <523729@nixpkgs.nixlore.dev> <523729.rc3295263340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523729#discussion_r3295311382
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
> @@ -32,6 +32,20 @@ There is a TeX Live packaging that lives entirely under attribute `texlive`.
>    )
>    ```
>  
> +- To exclude a package from a collection, use

Thank you for pointing this out! That is a much more concise approach, and it produces the same behavior.

> The subtle issue is that the fake package must appear early in the list, so that the dependency resolution sees the fake package first.

For me, it doesn't appear to matter whether the fake package comes before or after the collection.
I believe this is due to `builtins.genericClosure` always expanding the collection's dependency into the end of the list.

https://github.com/NixOS/nixpkgs/blob/29916453413845e54a65b8a1cf996842300cd299/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix#L86-L92
