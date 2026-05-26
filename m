From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nvidia-cutlass-dsl: init at 4.5.0
Date: Tue, 26 May 2026 09:59:40 +0000
Message-ID: <522219.rc3302935352@nixpkgs.nixlore.dev>
In-Reply-To: <522219.patch.1a4f8bb9de66@nixpkgs.nixlore.dev>
References: <522219@nixpkgs.nixlore.dev> <522219.patch.1a4f8bb9de66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522219#discussion_r3302935352
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix b/pkgs/development/python-modules/nvidia-cutlass-dsl/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  # The `cutlass` module is provided by `nvidia-cutlass-dsl-libs-base` via a `.pth` file.
> +  # pythonImportsCheck uses PYTHONPATH, which Python's site.py doesn't scan for `.pth` files.
> +  dontUsePythonImportsCheck = true;
> +
> +  # No tests in the Pypi archive
> +  doCheck = false;
> +
> +  meta = {

should this also have  sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];  ?
