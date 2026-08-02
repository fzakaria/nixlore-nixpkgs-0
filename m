From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: use timedelta for timeouts and durations
Date: Sun, 02 Aug 2026 10:35:41 +0000
Message-ID: <542374.rc3698716629@nixpkgs.nixlore.dev>
In-Reply-To: <542374.patch.d9befc64842c@nixpkgs.nixlore.dev>
References: <542374@nixpkgs.nixlore.dev> <542374.patch.d9befc64842c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542374#discussion_r3698716629
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
> @@ -548,7 +567,26 @@ def __exit__(self, a, b, c) -> None:
> [...]
> +            ) -> None:
> +                if timeout_seconds is not None:
> +                    if timeout is not None:
> +                        raise TypeError(
> +                            "wait() got both 'timeout' and 'timeout_seconds' arguments. Pass only 'timeout'"
> +                        )
> +                    warnings.warn(
> +                        "The 'timeout_seconds' argument is deprecated. Use 'timeout' instead.",

Same as with `retry()`, please add the location to the message.
