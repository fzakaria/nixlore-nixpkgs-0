From: "brokenglasszero" <brokenglasszero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: fails to launch
Date: Tue, 26 May 2026 13:50:17 +0000
Message-ID: <523427.c4544669222@nixpkgs.nixlore.dev>
In-Reply-To: <523427@nixpkgs.nixlore.dev>
References: <523427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523427#issuecomment-4544669222
X-GitHub-Login: brokenglasszero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'd like to share some more details about this issue,
> > With `programs.gamescope.capSysNice = true;` and `programs.steam.gamescopeSession.enable = true;` I am getting the same error: `bwrap: setuid use of bubblewrap is not supported in this build` If I have either (or both!) of them set to false in order to not use setuid (the fix [@RavingGrob](https://github.com/RavingGrob) mentioned in here) Steam still doesn't launch, I then get this error: `bwrap: Unexpected capabilities but not setuid, old file caps config?`
> > This issue doesn't seem to be steam-only; it also happens with the heroic launcher.
> 
> I managed to fix the `bwrap: Unexpected capabilities but not setuid, old file caps config?` issue, turns out the reason was that I pinned the 0.54.3 version of Hyprland, instead of a 0.55.X one. After updating to 0.55.2, both Steam and Heroic work
> 
> From what I gathered, this was caused by CAP_SYS_NICE remaining in Hyprland’s ambient capability set. Applications started from Hyprland inherited that ambient capability, and bubblewrap refused to run because it detected unexpected capabilities. This seems to be fixed in [hyprwm/Hyprland@73dae87](https://github.com/hyprwm/Hyprland/commit/73dae87de019649016d78a375693a2413ada0f5d).
> 
> So it looks like the `bwrap: Unexpected capabilities but not setuid, old file caps config?` issue was not Steam directly, but `CAP_SYS_NICE` leaking on outdated version of Hyprland.

I'm already on Hyprland 0.55.2 and I still have the issue.
