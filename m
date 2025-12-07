From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amazon-ion: include c_ext module
Date: Sun, 07 Dec 2025 20:47:54 +0000
Message-ID: <461391.rc2596591610@nixpkgs.nixlore.dev>
In-Reply-To: <461391.rc2596589422@nixpkgs.nixlore.dev>
References: <461391@nixpkgs.nixlore.dev> <461391.rc2596589422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461391#discussion_r2596591610
X-GitHub-Login: dotlambda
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

It depends on whether you need `python3Packages.cmake` or `pkgs.cmake`.
