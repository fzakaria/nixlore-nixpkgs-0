From: "dmizelle" <dmizelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: Crashes and No preview
Date: Tue, 14 Jul 2026 17:37:23 +0000
Message-ID: <513195.c4972174171@nixpkgs.nixlore.dev>
In-Reply-To: <513195@nixpkgs.nixlore.dev>
References: <513195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513195#issuecomment-4972174171
X-GitHub-Login: dmizelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also getting `free(): invalid size` with 2.4.1 using the current `nixos-unstable`. I think the mentioned PRs in this thread have already been merged in, but if there's anything else that needs testing, I can build locally. Thanks.
> 
> I've had that issue a few times, but it very well could be separate causes. When I first encountered that issue, I found swapping out the OrcaSlicer.conf inside your XDG config directory with a blank one would 'solve' the issue. When I encountered it, swapping the language from `en` to `en_US` worked for me.

What I realized was doing it for me was I tried to upgrade the Bambu Network Plug-in from Legacy to `02.03.00.62 (Latest)`. I had to go into `~/.config/OrcaSlicer/OrcaSlicer.conf` and remove the line with:

```
		"network_plugin_version": "02.03.00.62",
```

Unfortunately this means that I am stuck on the "Legacy" version of the plugin. When trying to switch to a previous version from Latest, but still in the `2.x` series of plug-ins, I get a message that it may crash on startup due to Bambu's signature verification.
