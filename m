From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyprland: add patch that fixes integration with hyprland
Date: Wed, 03 Dec 2025 09:27:45 +0000
Message-ID: <467280.rc2584308365@nixpkgs.nixlore.dev>
In-Reply-To: <467280.rc2583415076@nixpkgs.nixlore.dev>
References: <467280@nixpkgs.nixlore.dev> <467280.rc2583415076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467280#discussion_r2584308365
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyprland/package.nix b/pkgs/by-name/py/pyprland/package.nix
> @@ -19,6 +20,16 @@ python3Packages.buildPythonApplication rec {
>      hash = "sha256-rtAw6tdZY0BKb6Qjk/LHYYMB9nCPzkmw95wdjhJ191s=";
>    };
>  
> +  patches = [
> +    # Remove this patch from versions higher than 2.4.7-17.
> +    # Fixes integration with pyprland 0.52.0+.
> +    (fetchpatch {
> +      url = "https://github.com/hyprland-community/pyprland/compare/2.4.7...21c0479a52df41f15bb798e28f67daab8b1ad0e3.patch";

No, because the file pyprland/version.py had several changes since the release of 2.4.7, so the patching would fail in the same way as above. We *have to* ignore pyprland/version.py for the desired change to apply successfully.

Idk what is wrong but the following does not work either:
```
(fetchpatch {
      url = "https://github.com/hyprland-community/pyprland/commit/21c0479a52df41f15bb798e28f67daab8b1ad0e3.patch";
      sha256 = "sha256-yPgY2jWrTwGix0W0zYgzXm6PNoByx7cqRnHPkA26c94=";
      excludes = [ "pyprland/version.py" ];
    })
```
