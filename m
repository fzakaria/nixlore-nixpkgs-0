From: "Jackaed" <Jackaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.displayManager.gdm: GDM shows black screen after updating to 50.0
Date: Mon, 25 May 2026 13:04:18 +0000
Message-ID: <523332.c4534488935@nixpkgs.nixlore.dev>
In-Reply-To: <523332@nixpkgs.nixlore.dev>
References: <523332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523332#issuecomment-4534488935
X-GitHub-Login: Jackaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I went with
> ```
> XDG_DATA_DIRS DEFAULT="''${XDG_DATA_DIRS}:${config.services.displayManager.generic.environment.XDG_DATA_DIRS}"
> ```
> since we already define that for the display-service, we allow users to extend it, and we need the other share directories anyway (e.g. adwaita being used for the accessibility icon on the bottom right).
> 
> Sway works with #523948 for me, but niri gets stuck in the VM. I'll try it on real hardware later.

Tested on my laptop, niri is also getting stuck with this. I get "Gdm: GdmDisplay: Session never registered, failing" in the logs for the `display-manager` service.
