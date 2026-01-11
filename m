From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.accelerate: skip failing test on aarch64-linux
Date: Sun, 11 Jan 2026 21:45:06 +0000
Message-ID: <479141.rc2680346850@nixpkgs.nixlore.dev>
In-Reply-To: <479141.patch.5f6b173ceace@nixpkgs.nixlore.dev>
References: <479141@nixpkgs.nixlore.dev> <479141.patch.5f6b173ceace@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479141#discussion_r2680346850
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
> @@ -107,6 +107,8 @@ buildPythonPackage rec {
>      "CheckpointTest"
>      # TypeError: unsupported operand type(s) for /: 'NoneType' and 'int' (it seems cpuinfo doesn't work here)
>      "test_mpi_multicpu_config_cmd"
> +    # RuntimeError: There is no current event loop in thread 'MainThread'
> +    "test_accelerate_test"

this seems to be passing on hydra, and my local as well
