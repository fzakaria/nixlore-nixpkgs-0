From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: Switch retry() to use monotonic timer
Date: Fri, 26 Dec 2025 17:53:17 +0000
Message-ID: <474139.rc2648503915@nixpkgs.nixlore.dev>
In-Reply-To: <474139.rc2647723615@nixpkgs.nixlore.dev>
References: <474139@nixpkgs.nixlore.dev> <474139.rc2647723615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474139#discussion_r2648503915
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -93,20 +93,25 @@ def make_command(args: list) -> str:
>      return " ".join(map(shlex.quote, (map(str, args))))
>  
>  
> -def retry(fn: Callable, timeout: int = 900) -> None:
> -    """Call the given function repeatedly, with 1 second intervals,
> -    until it returns True or a timeout is reached.
> +def retry(fn: Callable, timeout: int = 900, interval: float = 1.0) -> None:

Opted to remove the interval here and focus on the monotonic aspects (as there's already a `seconds_interval` in `driver.py`).
