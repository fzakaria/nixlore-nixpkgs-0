From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: Switch retry() to use monotonic timer
Date: Fri, 26 Dec 2025 17:35:14 +0000
Message-ID: <474139.rc2648488420@nixpkgs.nixlore.dev>
In-Reply-To: <474139.rc2647725329@nixpkgs.nixlore.dev>
References: <474139@nixpkgs.nixlore.dev> <474139.rc2647725329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474139#discussion_r2648488420
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -93,20 +93,25 @@ def make_command(args: list) -> str:
> [...]
> -    for _ in range(timeout):
> +    while time.monotonic() - start_time < timeout:
>          if fn(False):
>              return
> -        time.sleep(1)
> +        time.sleep(interval)
> 
> -    if not fn(True):

Thank you for explaining this - it looked weird with the `return` before in the function when I first looked at it
