From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imageio: disable broken png tests
Date: Thu, 29 Oct 2026 17:54:07 +0000
Message-ID: <580338.rc4415966806@nixpkgs.nixlore.dev>
In-Reply-To: <580338.patch.e0619c26a7df@nixpkgs.nixlore.dev>
References: <580338@nixpkgs.nixlore.dev> <580338.patch.e0619c26a7df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580338#discussion_r4415966806
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
> @@ -102,8 +102,13 @@ buildPythonPackage rec {
> [...]
>    disabledTestMarks = [ "needs_internet" ];
>  
> -  # These tests require the old and vulnerable freeimage binaries; skip.
> -  disabledTestPaths = [ "tests/test_freeimage.py" ];
> +  disabledTestPaths = [
> +    # These tests require the old and vulnerable freeimage binaries; skip.
> +    "tests/test_freeimage.py"
> +    # These tests requiren an older version of pillow

```suggestion
    # These tests require an older version of pillow
```
