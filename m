From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: honor retry deadlines and propagate OCR timeouts
Date: Sat, 22 Aug 2026 23:06:09 +0000
Message-ID: <551321.rc3837227344@nixpkgs.nixlore.dev>
In-Reply-To: <551321.rc3792191905@nixpkgs.nixlore.dev>
References: <551321@nixpkgs.nixlore.dev> <551321.rc3792191905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551321#discussion_r3837227344
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -106,21 +106,28 @@ def make_command(args: list) -> str:
> [...]
> -
>      Has a default timeout of 15 minutes which can be modified.
>      The ``timeout_seconds`` argument is deprecated. Use ``timeout`` instead.
> +
> +    The function receives the time remaining, or None for an unbounded retry.
> +    The timeout is checked between calls, so a call which started before the
> +    deadline may finish after it.
> +    A timeout less than or equal to zero makes no call.

You are right. I will try removing the guards and see how it goes.
