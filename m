From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: avoid crashing when fds are closed during switch by using `systemd-run --wait --verbose` instead of `systemd-run --pipe`
Date: Mon, 20 Apr 2026 17:31:02 +0000
Message-ID: <506897.c4282953258@nixpkgs.nixlore.dev>
In-Reply-To: <506897@nixpkgs.nixlore.dev>
References: <506897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506897#issuecomment-4282953258
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco let's agree to disagree here. I would try to write a response for your comment but I think this will only cause unnecessary friction.

I am not against in fixing this issue in `nixos-rebuild-ng` if:

1. We can find a solution that doesn't change the current behavior (this is not the case of the current solution since it is changing the output format)
2. We can find a solution that works and is maintainable (this is not the case of the previous solution since it was neither workable nor maintainable)

And I really can't find any solution that fits both. `systemd-run --verbose` flag has a really bad output format and the only solution I could found for fixing the output format is by capturing the output from `systemd-run` and rewriting it, that doesn't fit the second criteria.

I also don't want to reintroduce the dual `journalctl` + `systemd-run`, I didn't like it initially and I don't want to reintroduce it since again this goes against the second criteria.

Remember that eventually all code that runs in `nixos-rebuild-ng` needs to be maintained by myself so once this code starts misbehaving it will be my fault when it breaks other user setups.

If you don't want this fix to land in stc that is fine too, it is just sad that this was introduced in the Rust rewrite when it used to work and now can't be fixed because stc is too low-level (but it wasn't before?) and it is now suddenly the responsibility of `nixos-rebuild-ng` to fix this.

So I think this will be one of the multiple issues of `nixos-rebuild` that will be opened by years until someone comes and find a clever way to fix it.
