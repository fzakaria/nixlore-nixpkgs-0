From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libparse-python: init at 0-unstable-2025-12-15
Date: Sun, 21 Dec 2025 06:17:58 +0000
Message-ID: <471693.rc2637607929@nixpkgs.nixlore.dev>
In-Reply-To: <471693.rc2637382846@nixpkgs.nixlore.dev>
References: <471693@nixpkgs.nixlore.dev> <471693.rc2637382846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471693#discussion_r2637607929
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libparse-python/package.nix b/pkgs/development/python-modules/libparse-python/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +buildPythonPackage {
> +  pname = "libparse-python";
> +  version = "0-unstable-2025-08-30";
> +
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {

> fetchPypi on https://pypi.org/project/lln-libparse/ is much faster:

That could be true, but it's preferred to fetch the repo, according to the [documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-contributing):

> It's generally preferable to fetch src directly from the repo and not from PyPI. Use fetchPypi when there's a clear technical reason to do so.

In this case, I don't think there is a good reason to do so as the repo is neither big, nor will you be fetching it all the time.
