From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river{,-classic}: mark aarch64-linux as a badPlatform
Date: Mon, 27 Jul 2026 16:26:31 +0000
Message-ID: <543338.c5093941686@nixpkgs.nixlore.dev>
In-Reply-To: <543338@nixpkgs.nixlore.dev>
References: <543338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543338#issuecomment-5093941686
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

haha, i'm probably the only person using river-classic on aarch64-linux. i have this in an overlay:
```
  river-classic = prev.river-classic.overrideAttrs (oldAttrs: {
    zigBuildFlags = (oldAttrs.zigBuildFlags or [ ]) ++ [
      "-Dllvm=true"
    ];
  });
```
it looks like it's fixed in main: https://codeberg.org/river/river-classic/commit/b1af960e1bea8506c25179775c18f902a5cb8c87

iirc the build failure on my machine was a weird error and not OOM though? for some reason my IP is blocked from hydra rn so i can't check the logs.

ig we should add that flag on aarch64-linux and remove it on the next update.
