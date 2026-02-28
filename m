From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sat, 28 Feb 2026 15:55:14 +0000
Message-ID: <478109.rc2867593436@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2779564960@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2779564960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2867593436
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
> @@ -1510,6 +1510,52 @@ def _execute(
> [...]
> +            self.log(f"Error: Journal directory {journal_path} never appeared.")
> +            return
> +
> +        # 2. Start the journalctl process
> +        # Using a loop here handles cases where journalctl might exit unexpectedly
> +        while self.process.poll() is None:  # While the container is still running
> +            with subprocess.Popen(
> +                ["journalctl", "-f", "-D", journal_path, "-o", "short-monotonic"],

So, I messed around a bit with time namespaces (basically adding `unshare -T` with various other flags before the `nixos-test-driver` invocation in `run.nix`. IMHO the biggest problem is that this kind of namespace only allows offsets relative to the current time. So yes, you could reset the monotonic clock, but only relative to what the system currently has which is still inherently racy.

I'm not entirely sure what to do here: I think have this resolution is valuable for seeing how much time is spent on certain things, however it feels very wrong to me to have the monotonic clock of the builder in here.

Maybe `short-precise` or `short-delta` is an option here?

Would like to hear what others think though! (cc @tfc @roberth).

EDIT: to make sure this isn't misunderstood: I don't think messing around with time namespaces is reasonable since this means we'd end up with a large chunk of code to maintain which doesn't even solve the problem fully, given the raciness. My suggestion would be to do `journalctl -o short-precise` instead. It's inconsistent, but not prone to confusion since we'd leak in monotonic time of the builder and we still get microsecond resolution.
