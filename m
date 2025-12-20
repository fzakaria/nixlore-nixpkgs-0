From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libparse-python: init at 0-unstable-2025-12-15
Date: Sat, 20 Dec 2025 21:39:30 +0000
Message-ID: <471693.rc2637382846@nixpkgs.nixlore.dev>
In-Reply-To: <471693.patch.3c05bbcfd5d0@nixpkgs.nixlore.dev>
References: <471693@nixpkgs.nixlore.dev> <471693.patch.3c05bbcfd5d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471693#discussion_r2637382846
X-GitHub-Login: donn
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

fetchPypi on https://pypi.org/project/lln-libparse/ is much faster:

```
src = fetchPypi {
    pname = "lln_libparse";
    inherit "0.56.0;
    inherit "sha256-diJCTDGODfwlOn7oQdKk/f2fvO/QfXuVg0e7/C7N2iw=";
  };
```
