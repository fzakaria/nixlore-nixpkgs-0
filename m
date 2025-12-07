From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amazon-ion: include c_ext module
Date: Sun, 07 Dec 2025 20:53:30 +0000
Message-ID: <461391.rc2596596041@nixpkgs.nixlore.dev>
In-Reply-To: <461391.rc2596589422@nixpkgs.nixlore.dev>
References: <461391@nixpkgs.nixlore.dev> <461391.rc2596589422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461391#discussion_r2596596041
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

Thank you. I didn't knew there is something Python specific in CMake.
It is used only for Ion C. So I guess it should be `pkgs.cmake`. I moved it.  
But I guess it still effectively pulls in `python3Packages.cmake` as in arguments it is just `cmake` alongside with `setuptools`.   
Does it mean I have to specify in arguments `pkgs` (or something similar) and write `pkgs.cmake`?
