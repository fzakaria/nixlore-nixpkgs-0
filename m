From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: avoid crashing when fds are closed during switch by using `systemd-run --wait --verbose` instead of `systemd-run --pipe`
Date: Mon, 20 Apr 2026 07:21:23 +0000
Message-ID: <506897.c4278610956@nixpkgs.nixlore.dev>
In-Reply-To: <506897@nixpkgs.nixlore.dev>
References: <506897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506897#issuecomment-4278610956
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The more I've thought about this, the more I've gone back to thinking that fixing it in stc is the wrong choice. The whole point of putting stc into a systemd-run is to control its environment better, and to give ownership over its execution to systemd.

I disagree. I am not sure how difficult it is to fix this in stc, but `systemd-run` is a implementation detail in the `nixos-rebuild-ng` that shouldn't be relied on. The initial purpose of `systemd-run` was to exactly avoid those disconnect issues but it seems it isn't helping, so it is my opinion that this `systemd-run` should be eventually replaced by something that better fit our specific needs.

But even without this happening I think we should ensure stc works correctly on PTY disconnects and does not panic instead, because again I don't want stc to rely in an implementation detail of `nixos-rebuild-ng`.
