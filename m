From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amazon-ion: include c_ext module
Date: Sun, 07 Dec 2025 21:08:35 +0000
Message-ID: <461391.rc2596606328@nixpkgs.nixlore.dev>
In-Reply-To: <461391.rc2596589422@nixpkgs.nixlore.dev>
References: <461391@nixpkgs.nixlore.dev> <461391.rc2596589422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461391#discussion_r2596606328
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amazon-ion/default.nix b/pkgs/development/python-modules/amazon-ion/default.nix
> @@ -23,15 +26,46 @@ buildPythonPackage rec {
> [...]
> +    substituteInPlace install.py \
> +      --replace-fail "check_call(['git'" "check_call(['true'"
>    '';
>  
> -  build-system = [ setuptools ];
> +  build-system = [
> +    setuptools
> +    cmake

~~I'll use `pkgs.cmake` since it is only referenced once.~~

After getting confused with https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/cmake/default.nix#L5-L10

Where I expect infinite recursion now I understand that `python-packages.nix` wasn't a typo. So that's how it manage to work

https://github.com/NixOS/nixpkgs/blob/f671268ba4032c5cb35e092396816728ff5fb244/pkgs/top-level/python-packages.nix#L2807

I'll assume that reason why this is preferred over just adding `pkgs` to input attreset is to keep list of dependencies in that attreset. Using  `pkgs` might get expanded all over the derivation and that makes reasoning about dependencies harder.
