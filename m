From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amazon-ion: include c_ext module
Date: Sun, 07 Dec 2025 20:43:26 +0000
Message-ID: <461391.rc2596589422@nixpkgs.nixlore.dev>
In-Reply-To: <461391.patch.a76d0f23d837@nixpkgs.nixlore.dev>
References: <461391@nixpkgs.nixlore.dev> <461391.patch.a76d0f23d837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461391#discussion_r2596589422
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

After adding `git` to `nativeBuildInputs` and reading [`buildPythonPackage` manual](https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-parameters) I'm no longer sure `cmake` belongs to `build-system`. But I see both examples. E.g. https://github.com/NixOS/nixpkgs/blob/a40440f13eb80881ab26734a36bb3005300e1e3d/pkgs/by-name/vo/voicevox-engine/pyopenjtalk.nix#L40-L44

and https://github.com/NixOS/nixpkgs/blob/a40440f13eb80881ab26734a36bb3005300e1e3d/pkgs/by-name/fa/fastcov/package.nix#L22-L27
