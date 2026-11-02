From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Test driver doctests
Date: Mon, 02 Nov 2026 08:05:53 +0000
Message-ID: <581841.rc4440070545@nixpkgs.nixlore.dev>
In-Reply-To: <581841.rc4437327181@nixpkgs.nixlore.dev>
References: <581841@nixpkgs.nixlore.dev> <581841.rc4437327181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581841#discussion_r4440070545
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -496,17 +538,10 @@ def get_unit_info(self, unit: str, user: str | None = None) -> dict[str, str]:
> [...]
> -        def tuple_from_line(line: str) -> tuple[str, str]:
> -            match = line_pattern.match(line)
> -            assert match is not None
> -            return match[1], match[2]
> -
>          return dict(
> -            tuple_from_line(line)
> +            parsed

the assert in old line 473 could never fire in this context, because `tuple_from_line` was only called after filtering `None` values out in old line 480. As `tuple_from_line` was not used elsewhere, the assert was dead code in this case.
