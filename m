From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: avoid crashing when fds are closed during switch by using `systemd-run --wait --verbose` instead of `systemd-run --pipe`
Date: Tue, 21 Apr 2026 06:33:19 +0000
Message-ID: <506897.c4286392965@nixpkgs.nixlore.dev>
In-Reply-To: <506897@nixpkgs.nixlore.dev>
References: <506897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506897#issuecomment-4286392965
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My hope is that we eventually get from systemd-run something like systemd-run --verbose --log-format=%s (or if there is someway we can get this result nowadays already), this would fix this issue in a clean way without adding complications.

I agree this would be ideal.  This option already exists in `journalctl` (`--output=cat`), so `systemd-run` would just have to pass along a flag to the `journalctl` command it invokes. So we should probably submit a PR like that, and hopefully it can be in the next systemd release for us to use.

In the meantime, since we can't wait for a systemd release without missing the 26.05 freeze, we can get the closest possible thing by just using this PR and filtering the output. Since it's in standard syslog format, it's as simple as `print(line.split("]: ", 1)[-1], file=sys.stderr)`. When we have the better option from upstream we can switch to that.

> Remember that eventually all code that runs in nixos-rebuild-ng needs to be maintained by myself so once this code starts misbehaving it will be my fault when it breaks other user setups.

The code you want added to stc-ng *also* has to be maintained. You're being unfair suggesting that it's only a maintenance problem if *you're* the maintainer.

> when it used to work and now can't be fixed

To be clear, it didn't *really* work before. Yes, the perl program would silently ignore if its stdio was disconnected, but any child processes would have the same problem. Any activation scripts or extra boot loader install scripts that would fail with disconnected stdio would have failed with the old stc, which won't be an issue if the whole unit's output is captured by the journal. Granted, that problem was not very much experienced, since child processes *usually* also didn't care about stdio being disconnected (emphasis on "usually", though).

> And yes, I know that this being colorized may not be as consequential as the remote activation breaking, but I am sure people rely on the TTY being connected for other things too. So this is another thing that we need to ensure works if we ship this solution.

I will point out that doing the kinds of interactive UIs that would require a TTY in activation scripts goes against [the documentation's suggestion](https://nixos.org/manual/nixos/stable/options#opt-system.activationScripts) that activation should be fast and idempotent, as well as the fact that systemd stage 1 is now the default and runs activation in a systemd unit where stdio is just connected to the journal. For the output alone, the color of the original text before being captured by the journal can be recovered with `journalctl --output=cat`, which we should really try to make possible with a `systemd-run -v --output=cat` option upstream as mentioned before.
