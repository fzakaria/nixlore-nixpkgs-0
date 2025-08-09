From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.wsgitools: include missing module (fix build)
Date: Sat, 09 Aug 2025 19:08:34 +0000
Message-ID: <432011.rc2264931319@nixpkgs.nixlore.dev>
In-Reply-To: <432011.rc2263911960@nixpkgs.nixlore.dev>
References: <432011@nixpkgs.nixlore.dev> <432011.rc2263911960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432011#discussion_r2264931319
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wsgitools/default.nix b/pkgs/development/python-modules/wsgitools/default.nix
> @@ -20,8 +21,11 @@ buildPythonPackage rec {
> [...]
>    build-system = [ setuptools ];
>  
> -  # the built-in asyncore library was removed in python 3.12
> -  dependencies = lib.optionals (pythonAtLeast "3.12") [ pyasyncore ];
> +  # the built-in asyncore and cgi libraries were removed in python 3.13
> +  dependencies = lib.optionals (pythonAtLeast "3.13") [
> +    pyasyncore
> +    legacy-cgi

moving everything `legacy-cgi` -> `standard-cgi` probably won't be a thing (even if the libraries might technically be compatible / do the same thing) since at least one project explicitly defines a dependency on `legacy-cgi`: https://github.com/Pylons/webob/blob/main/setup.py#L56-L58 which makes `pythonRuntimeDepsCheck` fail.

I assume as more people start introducing "compatibility" with 3.13, that's just gonna get more and we'll end up needing both

for `wsgitools` (this PR), I think it really doesn't matter
