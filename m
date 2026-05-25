From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.eth-utils: cleanup, skip failing test
Date: Mon, 25 May 2026 23:24:19 +0000
Message-ID: <524107.rc3300305068@nixpkgs.nixlore.dev>
In-Reply-To: <524107.rc3299914465@nixpkgs.nixlore.dev>
References: <524107@nixpkgs.nixlore.dev> <524107.rc3299914465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524107#discussion_r3300305068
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

yeah i might have mixed two PRs as well,

this one builds on linux for me 

```
[kirillvr@hagi:~/nixpkgs]$ nix-build -A  python3Packages.eth-utils
/nix/store/7981cr2xy7a12xjz6a8h118bp8zzj5a1-python3.13-eth-utils-6.0.0

[kirillvr@hagi:~/nixpkgs]$ git show
commit 1ccc9148471a144306b6e7b48fefbbd4f88b22a9 (HEAD -> master, origin/master, origin/HEAD)
```
