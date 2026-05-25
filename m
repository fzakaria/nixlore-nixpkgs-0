From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.eth-utils: cleanup, skip failing test
Date: Mon, 25 May 2026 23:27:48 +0000
Message-ID: <524107.rc3300313316@nixpkgs.nixlore.dev>
In-Reply-To: <524107.rc3299914465@nixpkgs.nixlore.dev>
References: <524107@nixpkgs.nixlore.dev> <524107.rc3299914465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524107#discussion_r3300313316
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-utils/default.nix b/pkgs/development/python-modules/eth-utils/default.nix
> @@ -47,13 +51,18 @@ buildPythonPackage rec {
> [...]
>    pythonImportsCheck = [ "eth_utils" ];
>  
> -  disabledTests = [ "test_install_local_wheel" ];
> +  disabledTests = [
> +    "test_install_local_wheel"
> +
> +    # AssertionError on fixture tests
> +    "test_type_inference"

Wow. I was actually on a slightly older `rev`  where it was indeed broken.
It fails for me on `nixos-unstable-small` (`b401e19c7941a94b2eca2ae650690156b9e8cb2c`). I'll close this PR.
