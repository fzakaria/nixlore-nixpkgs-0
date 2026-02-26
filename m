From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Thu, 26 Feb 2026 10:23:35 +0000
Message-ID: <463029.rc2858192468@nixpkgs.nixlore.dev>
In-Reply-To: <463029.rc2854906434@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev> <463029.rc2854906434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#discussion_r2858192468
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -663,6 +665,80 @@ def set_profile(
> [...]
> +    try:
> +        journalctl = run_wrapper_bg(
> +            [
> +                "journalctl",
> +                "-f",
> +                f"--unit={SYSTEMD_RUN_UNIT_NAME}",
> +                "--output=cat",
> +                "--since=now",

Take with a grain of salt my affirmation about `switch-to-activation{-ng}` handling multiple activations correctly, since I never looked at the code. This is why I would like a input from the maintainer @jmbaur.

> This does make the logs harder to find later, but that might be fine I guess. Do you know of a convenient way to find those past invocations?

What about using the timestamp as a unique name? If we use it with nanoseconds accuracy it is very unlikely we will ever crash, and it will be very easy to now what is the most recent activation: https://docs.python.org/3/library/time.html#time.time_ns.

If nanoseconds numbers are too big, we can switch to milliseconds, should be good enough.
