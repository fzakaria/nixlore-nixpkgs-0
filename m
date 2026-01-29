From: "damien" <damien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] localstack package improvements
Date: Thu, 29 Jan 2026 10:54:36 +0000
Message-ID: <464702.rc2741065287@nixpkgs.nixlore.dev>
In-Reply-To: <464702.rc2651956579@nixpkgs.nixlore.dev>
References: <464702@nixpkgs.nixlore.dev> <464702.rc2651956579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464702#discussion_r2741065287
X-GitHub-Login: damien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localstack/package.nix b/pkgs/by-name/lo/localstack/package.nix
> @@ -47,13 +50,22 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +  # Due to this, we'll encounter build errors when it attempts to set up cache directories
> +  # in the sandboxed build environment unless we tell it to create it's cache in a safe
> +  # directory.
> +  makeWrapperArgs = [
> +    "--set-default"
> +    "XDG_CACHE_HOME"
> +    "/tmp/cache"
> +  ];

Turns out the tests only required a writable directory at `XDG_CACHE_HOME`, and without that set `XDG_CACHE_HOME` was derived from `HOME`. Using a temporary directory during the test phase was sufficient, and once the dust settled I was also able to confirm that the runtime binary wasn't hard coding `XDG_CACHE_HOME` to `/tmp/cache`. Good catch!
