From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.triton: 3.6.0 -> 3.7.0; python3Packages.torch: 2.11.0 -> 2.12.0
Date: Fri, 22 May 2026 20:58:56 +0000
Message-ID: <519925.rc3291180785@nixpkgs.nixlore.dev>
In-Reply-To: <519925.rc3291089403@nixpkgs.nixlore.dev>
References: <519925@nixpkgs.nixlore.dev> <519925.rc3291089403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519925#discussion_r3291180785
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nix-drv-env/nix_drv_env.py b/pkgs/development/python-modules/nix-drv-env/nix_drv_env.py
> @@ -0,0 +1,16 @@
> [...]
> +    path = os.environ["NIX_ATTRS_JSON_FILE"]
> +    with open(path, mode="r") as f:
> +        return json.load(f)
> +
> +def cmakeFlags() -> list[str]:
> +    flags = env().get("cmakeFlags", [])
> +    assert isinstance(flags, list)
> +    assert "cmakeFlagsArray" not in drv_env()

🤦🏿 bad rename, I'll add a mypy hook
