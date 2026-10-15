From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gnome: 50.4 -> 51.0
Date: Thu, 15 Oct 2026 22:30:52 +0000
Message-ID: <559510.c6203617779@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510#issuecomment-6203617779
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running GNOME 51 for a month now with pretty much no issues, except one potential one since the beginning of the week, which I think is unrelated to the update:

After logging out, I have the weird issue that gdm "lags" sometimes. When I hit my user icon, the password field sometimes takes a while to appear, and if I try to log in it keeps "spinning", sometimes for up to a minute before finally signing me in.
I have already traced this down to the fact that my previous user session is just not properly terminating in time due to some services hanging and instead running into timeouts. From what I've gathered upstream this is then normal and expected gdm behaviour. The only thing that's unexpected is the "lagging password field", but I can also only reproduce this if I try to sign in within 2 minutes of logging off, so pretty sure it's related. 

This has only happened since the last rebase on staging-next, so it's possible it's something else than the update.
So far nobody else was able to reproduce this, and I was able to fix it by disabling Home Manager, so I'm pretty sure it's not directly related to the update. So unless somebody else is experiencing the same issue, I don't think we should consider this a blocker for merging.

---

I also just tested gdm with various other desktops and WMs, here's a report:

- Budgie: fails to build (budgie-backgrounds; [also on staging-next](https://hydra.nixos.org/build/349132191))
- CDE: :heavy_check_mark: 
- Cinnamon: :heavy_check_mark: 
- Cosmic: :heavy_check_mark: 
- herbstluftwm: :heavy_check_mark: 
- hyprland: fails to build (fix is #573247)
- labwc: :heavy_check_mark: 
- LXQt: :heavy_check_mark: 
- Lomiri: fails to build (fix is #573388)
- MATE: :heavy_check_mark: 
- Pantheon: :x: (gdm coredumps and doesn't even launch when Pantheon is enabled, I guess some old gnome-shell libs in the system env cause issues; Pantheon and GNOME can already not be installed together due to `environment.sessionVariables.NIX_GSETTINGS_OVERRIDES_DIR` conflict)
- Plasma: :heavy_check_mark: 
- Sway: :heavy_check_mark: 
- XFCE: :question: (If any other session was started since boot before XFCE was launched, XFCE doesn't launch complaining that a session manager is already running).

**I only tested sign-in and log-off, not locking**, since this isn't really expected work with anything but GNOME anyway (as far as I know; tried briefly with Plasma (which froze on a black screen, but that seemed more like a QEMU issue?) and Cinnamon (lock didn't trigger)).

I also **tried switch user** with Cinnamon and Plasma, which **didn't work** (nothing happens), but afaik this is also to be expected, but let me know if it isn't.

---

So if these results are expected and unless somebody sees any issues, we should be good to merge this for the next staging-next cycle.
