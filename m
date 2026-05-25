From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: added a method to exclude packages from TeX Live collections
Date: Mon, 25 May 2026 09:37:06 +0000
Message-ID: <523729.rc3297306010@nixpkgs.nixlore.dev>
In-Reply-To: <523729.patch.fb957e8b7c00@nixpkgs.nixlore.dev>
References: <523729@nixpkgs.nixlore.dev> <523729.patch.fb957e8b7c00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523729#discussion_r3297306010
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
> @@ -32,6 +32,16 @@ There is a TeX Live packaging that lives entirely under attribute `texlive`.
>    )
>    ```
>  
> +- To exclude a package from a collection, use a dummy package as below

I suppose we might as well document how to override packages, how about:

````suggestion
- Packages can be overriden by passing a new package with the same `pname` to `.withPackages`. For instance, the following replaces Asymptote with the version from Nixpkgs, which is usually more up to date:
  ```nix
  texliveMedium.withPackages (ps: [ asymptote ])
  ```

- To exclude a package from a collection, use a dummy package as below
````

Re `pkgs.texlivePackages`, it only exists for search.nixos.org, and it embeds some cumbersome tweaks meant to get packages built on Hydra, which unfortunately turned out to be a bad idea. I might be able to allow overlays on `texlive.pkgs` with some small changes, though, so I'll try that. Even then, `texlive.pkgs` is not really meant to be a stable public interface, so I would probably leave the functionality undocumented for now.
