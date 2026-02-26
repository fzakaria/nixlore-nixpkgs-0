From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Thu, 26 Feb 2026 09:54:48 +0000
Message-ID: <463029.rc2858065455@nixpkgs.nixlore.dev>
In-Reply-To: <463029.rc2854906434@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev> <463029.rc2854906434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#discussion_r2858065455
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

Ok, since I am both the author of nixos-rebuild-ng and also the author of this change (adding `systemd-run` to `nixos-rebuild` activation) in the original `nixos-rebuild`, let me clarify a few things.

> I suspect --unit was added here intentionally with that in mind - two switches running in parallel sounds messy and dangerous. 

No, the reason I added `--unit` was because the default names were ugly. If I remember correctly it was something like `run-X.service`.

Two switches running in parallel was never the concern before or in the original PR when this feature was initially added. It is kind the behavior now, but this was basically an accident.

I am actually pushing for having unique names for the activation unit since this is a long standing bug after the `systemd-run` was introduced: we should not block activation if there is an active `nixos-rebuild-switch-to-configuration` stuck for some reason (I think we have one issue open for this issue already).

~~`switch-to-activation` handles multiple simultanous activations without an issue, so we should just let it do its job.~~ Actually, better ask to the `switch-to-activation` maintainer what happens, CC @jmbaur.

> There seems to be a way we can have our cake and eat it, too, though: apparently each systemd unit invocation has an 'invocation id', and we can call journalctl with --invocation=xyz instead of --since=now to tail the logs of that specific invocation. That would mean a bit of a refactor, but seems like the way to go. I'll look into it later.

This is fine. I am still not happy that we will end up not solving the above issue though.
