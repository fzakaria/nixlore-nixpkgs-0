From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: honor retry deadlines and propagate OCR timeouts
Date: Sun, 16 Aug 2026 16:11:22 +0000
Message-ID: <551321.rc3792188987@nixpkgs.nixlore.dev>
In-Reply-To: <551321.patch.a940ebb9f51a@nixpkgs.nixlore.dev>
References: <551321@nixpkgs.nixlore.dev> <551321.patch.a940ebb9f51a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551321#discussion_r3792188987
X-GitHub-Login: Ma27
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

Please express the time remaining as `timedelta` instead. That's the direction we're going towards and I don't want to have new codepaths using raw floats introduced for this.
