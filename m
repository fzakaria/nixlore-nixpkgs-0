From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.wsgitools: include missing module (fix build)
Date: Fri, 08 Aug 2025 20:13:26 +0000
Message-ID: <432011.rc2263911960@nixpkgs.nixlore.dev>
In-Reply-To: <432011.patch.95dab8b63c23@nixpkgs.nixlore.dev>
References: <432011@nixpkgs.nixlore.dev> <432011.patch.95dab8b63c23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432011#discussion_r2263911960
X-GitHub-Login: NickCao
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

Why do we have both `standard-cgi` and `legacy-cgi`, maybe we should drop one of them.
