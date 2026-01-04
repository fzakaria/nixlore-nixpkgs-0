From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audacity: Crashes with "Unable to initi"... something about "Inappropriate ioctl"
Date: Sun, 04 Jan 2026 16:27:34 +0000
Message-ID: <476865.c3708226618@nixpkgs.nixlore.dev>
In-Reply-To: <476865@nixpkgs.nixlore.dev>
References: <476865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476865#issuecomment-3708226618
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also on niri. I see this in my niri logs when `xwayland-satellite` is working:

```
$ journalctl --user --unit niri --grep X11 --boot 0
Jan 04 16:10:09 deskpc niri[2203]: 2026-01-04T16:10:09.992382Z  INFO niri: listening on X11 socket: :0
Jan 04 16:10:10 deskpc niri[2203]: 2026-01-04T16:10:10.482737Z DEBUG niri::utils::xwayland::satellite: connection to X11 abstract socket; spawning xwayland-satellite
```

If I unset `DISPLAY` when running Audacity (effectively preventing it from using xwayland), I just get no output and no window, is this what you're seeing?
