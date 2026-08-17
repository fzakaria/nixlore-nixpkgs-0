From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: honor retry deadlines and propagate OCR timeouts
Date: Mon, 17 Aug 2026 13:08:28 +0000
Message-ID: <551321.rc3796615612@nixpkgs.nixlore.dev>
In-Reply-To: <551321.rc3792188987@nixpkgs.nixlore.dev>
References: <551321@nixpkgs.nixlore.dev> <551321.rc3792188987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551321#discussion_r3796615612
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -106,21 +106,28 @@ def make_command(args: list) -> str:
> [...]
> +_DEFAULT_RETRY_TIMEOUT = dt.timedelta(minutes=15)
> +
> +
>  def retry(
> -    fn: Callable,
> -    timeout_seconds: int | dt.timedelta | None = None,
> -    timeout: dt.timedelta | None = None,
> +    fn: Callable[[float | None], bool],

You are right. The rule I was trying to follow was:
- `dt.timedelta` at the public API
- `None` at every stdlib boundary to mean unbounded
- `float` + `inf` for internal deadline arithmetic

`fn` is clearly part of the public retry contract, so it should be `Callable[[dt.timedelta | None], bool]`[^1].

[^1]: barring other changes discussed
