From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Mon, 15 Sep 2025 11:14:25 +0000
Message-ID: <441728.rc2348667680@nixpkgs.nixlore.dev>
In-Reply-To: <441728.rc2348593761@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.rc2348593761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2348667680
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -27,18 +27,40 @@
> [...]
> +
>  buildPythonPackage rec {
>    pname = "unsloth";
> -  version = "2025.8.9";
> +  version = "2025.9.4";
>    pyproject = true;
>  
>    # Tags on the GitHub repo don't match

The issue is that Unsloth does not publish minor releases on GitHub 😑 (no tag, no GitHub release, ...), only major releases appear there.

One alternative would be to crawl for [git commits like this one](https://github.com/unslothai/unsloth/commit/cb78f0e83dc2d61fb1571b6e904eb2f064510d63), but that is a heavy process, would not work with `nix-update` or similar tools, and [the commit names are not consistent](https://github.com/unslothai/unsloth/commits/cb78f0e83dc2d61fb1571b6e904eb2f064510d63/unsloth/models/_utils.py). 

I would love to have Git tags, and opened an issue upstream but got no follow-up:
https://github.com/unslothai/unsloth/issues/2368

PyPI on the other hand does not contain the test files...

I attempted to only fetch the test file, but it has dependencies within the tests package.
