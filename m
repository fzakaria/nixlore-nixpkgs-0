From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchurl: builder.sh: handle `urls` as a Bash array
Date: Thu, 18 Dec 2025 11:43:20 +0000
Message-ID: <471851.rc2630716390@nixpkgs.nixlore.dev>
In-Reply-To: <471851.patch.1e5ca4eadb86@nixpkgs.nixlore.dev>
References: <471851@nixpkgs.nixlore.dev> <471851.patch.1e5ca4eadb86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471851#discussion_r2630716390
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -35,6 +35,18 @@ let
>    # "gnu", etc.).
>    sites = builtins.attrNames mirrors;
>  
> +  resolveUrl =

I almost commented:

```suggestion
  resolvedUrls =
```

...until I remembered this is a _function_ not the resolved list.

---

Is it worth adding a doc-comment to remind skim-readers that this is a function, and also to serve as a reference?

Here's a starting point, although you could probably shorten it and/or clarify any inaccuracies:

```suggestion
  /**
    Resolve a URL against the available mirrors.
    
    If the input is a `"mirror://"` URL, it is normalized.
    If no corresponding mirror is found, an error is thrown.
    Otherwise, the URL is returned unmodified in a singleton list.
    
    Mirror URLs should be formatted as:
    ```
    mirror://{mirror_name}/{path}
    ```

    The specified `mirror_name` must correspond to an entry in `pkgs/build-support/fetchurl/mirrors.nix`, otherwise an error is thrown.
    
    # Inputs
    
    `url` (String)
    : A (possibly `"mirror://"`) URL to resolve.
    
    # Output
    
    A list of resolved URLs.
  */
  resolveUrl =
```
