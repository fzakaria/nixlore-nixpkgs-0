From: "Summanis" <Summanis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdePackages: Plasma 6.7.5 -> 6.8
Date: Thu, 10 Sep 2026 22:47:05 +0000
Message-ID: <561955.c5626460602@nixpkgs.nixlore.dev>
In-Reply-To: <561955@nixpkgs.nixlore.dev>
References: <561955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561955#issuecomment-5626460602
X-GitHub-Login: Summanis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build my NixOS config as-is with the error message
```
error: Cannot build '/nix/store/h0r72y1f66kan9d3y22bm28vri963g4z-desktops.drv'. 
Reason: builder failed with exit code 1. Output paths: /nix/store/g1ab4rdjrhxs3ld88l8yr2aknj6xhd98-desktops 
Last 2 log lines: 
> Couldn't find provided session name, plasmax11.desktop, in session package plasma-workspace-6.7.90: 
> /nix/store/cza7xwyi9xsbg658avdh2181ms12wz1m-plasma-workspace-6.7.90-sessions
```

Removing "plasmax11" from passthrough.providedSessions in pkgs/kde/plasma/plasma-workspace/default.nix fixed this issue, though actually using the plasma desktop at this point is glacially slow, to the point that the audio service times out.
