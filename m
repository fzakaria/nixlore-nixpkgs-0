From: "jtrrll" <jtrrll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: use timedelta for timeouts and durations
Date: Mon, 03 Aug 2026 14:03:57 +0000
Message-ID: <542374.rc3704611380@nixpkgs.nixlore.dev>
In-Reply-To: <542374.rc3698715572@nixpkgs.nixlore.dev>
References: <542374@nixpkgs.nixlore.dev> <542374.rc3698715572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542374#discussion_r3704611380
X-GitHub-Login: jtrrll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -99,24 +101,47 @@ def make_command(args: list) -> str:
> [...]
>      """
> +    if timeout_seconds is not None:
> +        if timeout is not None:
> +            raise TypeError(
> +                "retry() got both 'timeout' and 'timeout_seconds' arguments. Pass only 'timeout'"
> +            )
> +        warnings.warn(
> +            "The 'timeout_seconds' argument is deprecated. Use 'timeout' instead.",

Is this sufficient? Or should I qualify the function name in some way?
`"wait(): The 'timeout_seconds' argument is deprecated. Use 'timeout' instead."`
