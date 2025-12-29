From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] localstack package improvements
Date: Mon, 29 Dec 2025 23:53:49 +0000
Message-ID: <464702.rc2651956579@nixpkgs.nixlore.dev>
In-Reply-To: <464702.patch.6ccee649739e@nixpkgs.nixlore.dev>
References: <464702@nixpkgs.nixlore.dev> <464702.patch.6ccee649739e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464702#discussion_r2651956579
X-GitHub-Login: Sigmanificient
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

Is this needed at runtime (outside of testing the package)? Otherwise it might be better to use this instead:
```suggestion
  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
```
