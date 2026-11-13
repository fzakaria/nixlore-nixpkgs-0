From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-automodapi: fix build
Date: Fri, 13 Nov 2026 01:25:23 +0000
Message-ID: <585392.rc4558576520@nixpkgs.nixlore.dev>
In-Reply-To: <585392.patch.103cba7ed3d8@nixpkgs.nixlore.dev>
References: <585392@nixpkgs.nixlore.dev> <585392.patch.103cba7ed3d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585392#discussion_r4558576520
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-automodapi/default.nix b/pkgs/development/python-modules/sphinx-automodapi/default.nix
> @@ -21,7 +21,7 @@ buildPythonPackage rec {
>      owner = "astropy";
>      repo = "sphinx-automodapi";
>      tag = "v${version}";
> -    hash = "sha256-u7paD0W7sqUaW9A630AG5jjnX6CJT6PhrQtthQvlXhA=";
> +    hash = "sha256-Sp0gQiJfHZ/aEgfO3v6e5dBJiLgq5XtZBv0Te0j/0BA=";
>      leaveDotGit = true;

`leaveDotGit` causes the hash to be non-reproducible: https://github.com/NixOS/nixpkgs/blob/1331aaa098bd463744d486d5d7e2ca152c45d74d/doc/build-helpers/fetchers.chapter.md#L793-L798

The package builds fine without it, so the easiest is removing this option and regenerating the hash:

```suggestion
    hash = "sha256-GQWZl9KsofeCQkpNXENSsmNtKXlnYImlK2E4J8hDRnw=";
```
