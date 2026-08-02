From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: use timedelta for timeouts and durations
Date: Sun, 02 Aug 2026 10:28:14 +0000
Message-ID: <542374.rc3698698953@nixpkgs.nixlore.dev>
In-Reply-To: <542374.patch.d9befc64842c@nixpkgs.nixlore.dev>
References: <542374@nixpkgs.nixlore.dev> <542374.patch.d9befc64842c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542374#discussion_r3698698953
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -509,14 +547,33 @@ def check_failure(_last_try: bool) -> bool:
> [...]
> +        if secs is not None:
> +            if duration is not None:
> +                raise TypeError(
> +                    "sleep() got both 'duration' and 'secs'. Pass only 'duration'"
> +                )
> +            warnings.warn(
> +                "The 'secs' argument is deprecated. Use 'duration' instead.",
> +                DeprecationWarning,

The deprecation warning isn't being rendered, see https://docs.python.org/3/library/warnings.html#warning-categories .

I'd suggest to just leave out the category argument.
