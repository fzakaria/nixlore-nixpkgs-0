From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: use timedelta for timeouts and durations
Date: Sun, 02 Aug 2026 10:35:16 +0000
Message-ID: <542374.rc3698715572@nixpkgs.nixlore.dev>
In-Reply-To: <542374.patch.d9befc64842c@nixpkgs.nixlore.dev>
References: <542374@nixpkgs.nixlore.dev> <542374.patch.d9befc64842c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542374#discussion_r3698715572
X-GitHub-Login: Ma27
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

With `DeprecationWarning` removed, the warnings are rendered as follows:

```
??? Warning (UserWarning): The 'timeout_seconds' argument is deprecated. Use 'timeout' instead.
    File "/nix/store/cwixligppaz4jff46pch028np7hfdis1-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 122
```

Can you mention which function that is, please?

Each call inside the test-driver uses it right, so if this warning ever happens, this must come from a testScript, so I guess it's an OK assumption that `retry()` is the one being misused, not some wrapper using it internally.
