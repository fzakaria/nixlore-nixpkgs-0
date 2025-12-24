From: "RavingGrob" <RavingGrob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyfin: Add more lockdown options
Date: Wed, 24 Dec 2025 21:52:45 +0000
Message-ID: <469282.c3690540269@nixpkgs.nixlore.dev>
In-Reply-To: <469282@nixpkgs.nixlore.dev>
References: <469282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469282#issuecomment-3690540269
X-GitHub-Login: RavingGrob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RavingGrob it shouldn't, but you can test removing some of the hardening options by running:
> 
> ```
> systemctl --runtime edit jellyfin.service 
> ```
> 
> And adding this to the drop-in file:
> 
> ```ini
> [service]
> CapabilityBoundingSet=~
> ProcSubset=all
> ProtectClock=false
> ProtectProc=default
> ProtectSystem=false
> SystemCallFilter=
> ```

@minijackson Yeah, so adding that and restarting Jellyfin didn't change the behaviour. Pretty weird, and unfortunate that there doesn't seem to be any logs that could help diagnose where this is coming from. 

But adding paths manually does seem to still work, so it's not a permission issue from what I see.

Thank you for the help.

EDIT: I just found out that I have to type part of the path and *then* hit the search button for something to show up. That wasn't the default behaviour from what I recall.
