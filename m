From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: avoid crashing when fds are closed during switch by using `systemd-run --wait --verbose` instead of `systemd-run --pipe`
Date: Mon, 20 Apr 2026 02:37:57 +0000
Message-ID: <506897.c4277513959@nixpkgs.nixlore.dev>
In-Reply-To: <506897@nixpkgs.nixlore.dev>
References: <506897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506897#issuecomment-4277513959
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The more I've thought about this, the more I've gone back to thinking that fixing it in stc is the wrong choice. The whole point of putting stc into a `systemd-run` is to control its environment better, and to give ownership over its execution to systemd. With `--pipe` or `--pty`, we're giving up those purposes, and then accounting for the problem that creates by adding more complicated logging / IO redirection to stc. It's a big game of gymnastics to avoid doing what we were trying to do in the first place. It's so much simpler to just let the service log to the journal like normal and then passively echo that journal back to the user.

The problem we had the last time we tried it was just the fact that we were running two `sudo`s simultaneously.

```bash
$ sudo bash -c 'yes | head -n 3' & sudo bash -c 'yes | head -n 3'
y
 y
  y
   y
y
y

$ bash -c 'yes | head -n 3' & bash -c 'yes | head -n 3'
y
y
y
y
y
y

```

But I think that passing through journal output is the right way to do what we want to do here (i.e. show output to the user, log it in the journal, and isolate stc from the calling environment). And solving the issue with two `sudo`s should not be hard; indeed `systemd-run -v` solves it by only needing one `sudo` and not needing all the background process logic that was used last time. If the log formatting is a problem, it shouldn't be that hard to either filter it (it's a standard log format) or just spawn both our own `journalctl` and `systemd-run` with one `sudo` (frankly, I think we should be using one `sudo` for *all* privileged operations we do in nixos-rebuild).
