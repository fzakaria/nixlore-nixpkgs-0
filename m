From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Thu, 26 Feb 2026 09:21:52 +0000
Message-ID: <463029.rc2857907711@nixpkgs.nixlore.dev>
In-Reply-To: <463029.rc2854906434@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev> <463029.rc2854906434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#discussion_r2857907711
X-GitHub-Login: raboof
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

OK, I looked into this some more, and it turns out that if you don't pass `--unit`, `systemd-run` will generate a unique unit name as well, so that removes my worry that it would be 'non-idiomatic'.

It also changes the behavior: apparently systemd makes sure there's no two invocations of the same unit run in parallel, by name. I suspect `--unit` was added here intentionally with that in mind - two switches running in parallel sounds messy and dangerous. Also, if I want to see, say, yesterday's switch log, it's convenient when it doesn't have a hard-to-find unit name.

There seems to be a way we can have our cake and eat it, too, though: apparently each systemd unit invocation has an 'invocation id', and we can call `journalctl` with `--invocation=xyz` instead of `--since=now` to tail the logs of that specific invocation. That would mean a bit of a refactor, but seems like the way to go. I'll look into it later.
