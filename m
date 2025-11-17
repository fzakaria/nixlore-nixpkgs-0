From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: fails when stopping services disconnects the fds
Date: Mon, 17 Nov 2025 09:00:30 +0000
Message-ID: <462179.c3540659802@nixpkgs.nixlore.dev>
In-Reply-To: <462179@nixpkgs.nixlore.dev>
References: <462179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462179#issuecomment-3540659802
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summarizing some diagnosis with @ElvishJerricco on matrix: we have confirmed that indeed when running `switch-to-configuration-ng` inside of `systemd-run`, because of the `--pipe`, when stderr is closed a write to stderr will cause `switch-to-configuration-ng` to panic (and the error to disappear since stderr is closed).

Since `switch-to-configuration-ng` will spawn other processes that should also have a functioning stderr, the most promising solution would seem to be to start a `journalctl -f -u nixos-rebuild-switch-to-configuration` before switching, then do the switch in `systemd-run` without `--pipe`, and then kill the journalctl.

This might break some workflows that rely on being able to pass things to the activation via stdin, but that still seems like a net benefit.
