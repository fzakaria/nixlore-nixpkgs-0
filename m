From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: honor retry deadlines and propagate OCR timeouts
Date: Sun, 16 Aug 2026 16:55:04 +0000
Message-ID: <551321.rc3792275776@nixpkgs.nixlore.dev>
In-Reply-To: <551321.patch.2e90548003fa@nixpkgs.nixlore.dev>
References: <551321@nixpkgs.nixlore.dev> <551321.patch.2e90548003fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551321#discussion_r3792275776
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

Do you think it makes sense to still keep the "last chance" thingy? Not only for backwards-compat, I'm a little uneasy about people having to implement constructs like this by hand whenever they want useful log output.
