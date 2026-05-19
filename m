From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: don't restart niri.service on switch
Date: Tue, 19 May 2026 20:40:47 +0000
Message-ID: <519740.c4491859618@nixpkgs.nixlore.dev>
In-Reply-To: <519740@nixpkgs.nixlore.dev>
References: <519740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519740#issuecomment-4491859618
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For my part, to make it work properly, I had to add this
> ```nix
> systemd.user.services.niri.stopIfChanged = false;
> ```

That's weird, because that option should be a no-op for units with `restartIfChanged = false`, which includes niri with this PR applied.

I'm on mobile though, so I didn't double check the switch-to-configuration implementation. If what you say is true, then that would probably mean that there is a bug somewhere in s-t-c.
