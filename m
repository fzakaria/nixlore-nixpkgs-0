From: "nacno-toporiame" <nacno-toporiame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: added a method to exclude packages from TeX Live collections
Date: Mon, 25 May 2026 11:49:00 +0000
Message-ID: <523729.rc3297961317@nixpkgs.nixlore.dev>
In-Reply-To: <523729.rc3297306010@nixpkgs.nixlore.dev>
References: <523729@nixpkgs.nixlore.dev> <523729.rc3297306010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523729#discussion_r3297961317
X-GitHub-Login: nacno-toporiame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
> @@ -32,6 +32,16 @@ There is a TeX Live packaging that lives entirely under attribute `texlive`.
>    )
>    ```
>  
> +- To exclude a package from a collection, use a dummy package as below

Actually let's keep them separate, maybe reword a bit to keep the language consistent.
````suggestion
- Packages can be overriden by passing a new package with the same `pname` to `.withPackages`. For instance, the following replaces Asymptote with the version from Nixpkgs, which is usually more up to date:
  ```nix
  texliveMedium.withPackages (ps: [ asymptote ])
  ```

- To exclude a package from a collection, use an empty override as below:
````
