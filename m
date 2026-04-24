From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: avoid crashing when fds are closed during switch by using `systemd-run --wait --verbose` instead of `systemd-run --pipe`
Date: Fri, 24 Apr 2026 10:11:03 +0000
Message-ID: <506897.c4312382782@nixpkgs.nixlore.dev>
In-Reply-To: <506897@nixpkgs.nixlore.dev>
References: <506897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506897#issuecomment-4312382782
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I know that this being colorized may not be as consequential as the remote activation breaking, but I am sure people rely on the TTY being connected for other things too.
> 
> FWIW I confirmed that with `systemd-run --wait --verbose --output=cat` and passing `--color=always` to `nvd` I can get colored output. Of course this is not transparent and does not extend to other uses of the TTY. My understanding of TTY's is incomplete, but it looks like the main alternative to this PR, #506745 , seems to have the same limitation.

This makes sense. The main reason we are missing the color output is probably because since the TTY is not connected the application thinks that the output is a file instead and disables colors.
