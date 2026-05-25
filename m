From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.eth-utils: cleanup, skip failing test
Date: Mon, 25 May 2026 20:54:09 +0000
Message-ID: <524107.rc3299914465@nixpkgs.nixlore.dev>
In-Reply-To: <524107.patch.ba36dcb747c3@nixpkgs.nixlore.dev>
References: <524107@nixpkgs.nixlore.dev> <524107.patch.ba36dcb747c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524107#discussion_r3299914465
X-GitHub-Login: kirillrdy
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

this passes for me on d764fde73368f5da731a9813b7cde8d205eb2931\

aarch64-darwin
