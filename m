From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: added a method to exclude packages from TeX Live collections
Date: Sun, 24 May 2026 20:32:58 +0000
Message-ID: <523729.rc3295263340@nixpkgs.nixlore.dev>
In-Reply-To: <523729.patch.fb957e8b7c00@nixpkgs.nixlore.dev>
References: <523729@nixpkgs.nixlore.dev> <523729.patch.fb957e8b7c00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523729#discussion_r3295263340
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

Good idea, thanks! What do you think about documenting this approach instead?
https://github.com/NixOS/nixpkgs/blob/db1afdd80869a08217dff49fb27f11b537e3e6ac/pkgs/tools/typesetting/tex/texlive/bin.nix#L809-L814
i.e. passing an attribute set with the same pname, but no content. That will effectively remove the package from the package set.

The subtle issue is that the fake package must appear early in the list, so that the dependency resolution sees the fake package first.
