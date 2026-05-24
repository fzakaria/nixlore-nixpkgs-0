From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.eth-utils: disable failing typing tests
Date: Sun, 24 May 2026 15:46:10 +0000
Message-ID: <523103.rc3294902547@nixpkgs.nixlore.dev>
In-Reply-To: <523103.patch.d6c392b6f16a@nixpkgs.nixlore.dev>
References: <523103@nixpkgs.nixlore.dev> <523103.patch.d6c392b6f16a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523103#discussion_r3294902547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-utils/default.nix b/pkgs/development/python-modules/eth-utils/default.nix
> @@ -49,6 +49,10 @@ buildPythonPackage rec {
>  
>    disabledTests = [ "test_install_local_wheel" ];
>  
> +  disabledTestPaths = [
> +    "tests/core/functional-utils/test_type_inference.py"

```suggestion
    # type tests fail like:
    #   Revealed type is "builtins.tuple[builtins.int, ...]"
    "tests/core/functional-utils/test_type_inference.py"
```
