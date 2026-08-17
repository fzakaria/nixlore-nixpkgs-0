From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: honor retry deadlines and propagate OCR timeouts
Date: Mon, 17 Aug 2026 13:12:10 +0000
Message-ID: <551321.rc3796640358@nixpkgs.nixlore.dev>
In-Reply-To: <551321.rc3792275776@nixpkgs.nixlore.dev>
References: <551321@nixpkgs.nixlore.dev> <551321.rc3792275776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551321#discussion_r3796640358
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/custom-ca.nix b/nixos/tests/custom-ca.nix
> @@ -156,14 +160,23 @@ let
> [...]
> -                retry(window_is_visible)
> +                try:
> +                    retry(window_is_visible)
> +                except RequestedAssertionFailed:
> +                    machine.log(
> +                        f"Timed out matching {cls}. Last xdotool output: {last_stdout}"
> +                    )
> +                    raise

What do you think about making `last_try` an optional flag on `retry`? When set, it would preserve the existing behaviour and invoke `fn` once after the timeout with `last_try=True`.

This would still be a breaking change to the callback interface:
- `last_try` would become an optional keyword argument rather than the current positional argument.
- `timeout` would remain the first positional argument. I think replacing `last_try` with the remaining timeout makes sense, but making the timeout keyword-only would also be possible.

and release notes would be updated accordingly, but this would let us:
- make the new timeout semantics the default, so retry no longer starts a call after its timeout
- retain the existing `last_try` behavior for callers that explicitly need a final attempt
- migrate the in-tree users without having to reimplement the old final-attempt behavior in each caller. For example:
  ```py
  retry(check_active, ...)               # `check_active` currently doesn't use `last_try` positional arg
  retry(tty_matches, last_try=True, ...) # `tty_matches` currently use `last_try` positional arg
  ```
  would allow us to change the callback signatures without otherwise changing their behavior.

The important distinction would be that `last_try=True` explicitly opts into a call after the timeout, whereas the default behavior would honor the timeout strictly.

This would avoid the change and make the relevant review in https://github.com/NixOS/nixpkgs/pull/551321#discussion_r3792204063 redundant.
