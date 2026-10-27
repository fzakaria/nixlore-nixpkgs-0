From: "Username404-59" <Username404-59@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epic-games-launcher: init at 0.121.0
Date: Tue, 27 Oct 2026 19:19:00 +0000
Message-ID: <574139.c6451350868@nixpkgs.nixlore.dev>
In-Reply-To: <574139@nixpkgs.nixlore.dev>
References: <574139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574139#issuecomment-6451350868
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > hey I got "Error: xrandr is not installed or not in PATH." when trying to launch a game so I think some dependencies are probably still missing
> 
> Which game was it? I haven't hit this error in my testing. From what I can see it comes from GE-Proton's `proton` script, which runs `xrandr` to detect the primary monitor when the Wine Wayland driver is enabled. Do you have `PROTON_ENABLE_WAYLAND=1` set?
> 
> I wanted to avoid adding a lot of packages that may not be needed, so locally I'm following the same approach as heroic (`steam.buildRuntimeEnv` with `extraPkgs`/`extraLibraries`/`extraEnv` overridable), plus `python3`, since heroic launches Proton through `umu-run` while this launcher runs GE-Proton's `proton` script directly, and `xrandr` for the case above. If you have other errors or logs, let me know and I'll look into it, so I can add the packages that are actually needed.

Yeah I did have PROTON_ENABLE_WAYLAND set, it's my bad 👍
Disabling it does fix it
