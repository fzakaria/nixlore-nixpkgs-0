From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: use configuration file instead of scattered env vars
Date: Thu, 16 Apr 2026 20:22:58 +0000
Message-ID: <510385.rc3096152510@nixpkgs.nixlore.dev>
In-Reply-To: <510385.rc3095772237@nixpkgs.nixlore.dev>
References: <510385@nixpkgs.nixlore.dev> <510385.rc3095772237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510385#discussion_r3096152510
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
> @@ -235,12 +167,14 @@ def generate_driver_symbols() -> None:
> [...]
> -        tests="",
> +        config=DriverConfiguration(
> +            vms=dict(),
> +            containers=dict(),
> +            vlans=[],
> +            global_timeout=0,
> +            enable_ssh_backdoor=False,
> +            test_script=Path("testScriptWithTypes"),

the whole function is going to disappear with https://github.com/NixOS/nixpkgs/pull/509615
