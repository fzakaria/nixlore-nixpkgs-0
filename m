From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: nvidia application profile
Date: Sun, 07 Dec 2025 10:42:34 +0000
Message-ID: <468569.c3621904554@nixpkgs.nixlore.dev>
In-Reply-To: <468569@nixpkgs.nixlore.dev>
References: <468569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468569#issuecomment-3621904554
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A similar issue occurred on my machine, not only for Wayland compositor, but also for all other programs (Electron, Paraview, etc). I used to have 4060 laptop GPU (with 8G VRAM). After I do something for about half an hour in Paraview, all VRAM was eaten then paraview crash. I also noticed the VRAM allocated by electron apps (e.g. Element) grow steadily over time.

I simply applied the rule to all programs, and then the issue was gone. I have not noticed any drawback.

```
        environment.etc."nvidia/nvidia-application-profiles-rc.d/vram" =
        {
          source = inputs.pkgs.writeText "save-vram" (builtins.toJSON
          {
            rules = [{ pattern = { feature = "true"; matches = ""; }; profile = "save-vram"; }];
            profiles = [{ name = "save-vram"; settings = [{ key = "GLVidHeapReuseRatio"; value = 0; }]; }];
          });
        };
```
