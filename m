From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openai: 3.14.1 -> 3.51.0
Date: Wed, 25 Nov 2026 20:15:04 +0000
Message-ID: <589169.rc4700332769@nixpkgs.nixlore.dev>
In-Reply-To: <589169.rc4700065070@nixpkgs.nixlore.dev>
References: <589169@nixpkgs.nixlore.dev> <589169.rc4700065070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589169#discussion_r4700332769
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
> @@ -120,6 +124,21 @@ buildPythonPackage (finalAttrs: {
>  
>      # flaky
>      "tests/lib/test_azure_redirects.py::test_sync_redirect_origin"
> +
> +    # FileNotFoundError: [Errno 2] No such file or directory: 'git'

Tried it, it didn't help. We went from `no such file or directory: 'git'` to ` No such file or directory: /build/pytest-of-n...`.

Looking at the source code, it tries to construct a temporary directory, run `uv` in it, then run `git` in it.

After adding `gitMinimal`, I tried use the usual fixes: `writableTmpDirAsHomeHook` in `NativeCheckInputs` and `preCheck` with `HOME = $(mktemp -d)`. Still the same failure.
