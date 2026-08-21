From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: honor retry deadlines and propagate OCR timeouts
Date: Fri, 21 Aug 2026 18:01:08 +0000
Message-ID: <551321.rc3832524379@nixpkgs.nixlore.dev>
In-Reply-To: <551321.rc3792275776@nixpkgs.nixlore.dev>
References: <551321@nixpkgs.nixlore.dev> <551321.rc3792275776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551321#discussion_r3832524379
X-GitHub-Login: Ma27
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

> The important distinction would be that last_try=True explicitly opts into a call after the timeout, whereas the default behavior would honor the timeout strictly.

I'd honestly prefer to keep it the default.
I think the combination of wanting to log what the retried function returned before failing AND not breaking tests will help more people than stricter timing guarantees.
