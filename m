From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: avoid crashing when fds are closed during switch by using `systemd-run --wait --verbose` instead of `systemd-run --pipe`
Date: Tue, 21 Apr 2026 07:28:48 +0000
Message-ID: <506897.c4286671468@nixpkgs.nixlore.dev>
In-Reply-To: <506897@nixpkgs.nixlore.dev>
References: <506897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506897#issuecomment-4286671468
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > My hope is that we eventually get from systemd-run something like systemd-run --verbose --log-format=%s (or if there is someway we can get this result nowadays already), this would fix this issue in a clean way without adding complications.
> 
> I agree this would be ideal. This option already exists in `journalctl` (`--output=cat`), so `systemd-run` would just have to pass along a flag to the `journalctl` command it invokes. So we should probably submit a PR like that, and hopefully it can be in the next systemd release for us to use.

Already done (https://github.com/systemd/systemd/pull/41522), expected in systemd 261

> In the meantime, since we can't wait for a systemd release without missing the 26.05 freeze, we can get the closest possible thing by just using this PR and filtering the output. Since it's in standard syslog format, it's as simple as `print(line.split("]: ", 1)[-1], file=sys.stderr)`. When we have the better option from upstream we can switch to that.

At this point I'm fine with waiting tbh.
