From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: use timedelta for timeouts and durations
Date: Fri, 31 Jul 2026 09:56:05 +0000
Message-ID: <542374.rc3689600322@nixpkgs.nixlore.dev>
In-Reply-To: <542374.patch.d9befc64842c@nixpkgs.nixlore.dev>
References: <542374@nixpkgs.nixlore.dev> <542374.patch.d9befc64842c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542374#discussion_r3689600322
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -99,24 +101,27 @@ def make_command(args: list) -> str:
>      return " ".join(map(shlex.quote, (map(str, args))))
>  
>  
> -def retry(fn: Callable, timeout_seconds: int = 900) -> None:
> +def retry(fn: Callable, timeout: Duration = dt.timedelta(minutes=15)) -> None:

Strictly speaking this is a breaking change since we don't accept `timeout_seconds` anymore, no?

One cheap way to solve this for now is to accept that argument as well, throw if both timeout & timeout_seconds are not None and raise a deprecation warning if `timeout_seconds` is not None.
