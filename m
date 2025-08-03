From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] openrazer: 3.10.1 -> 3.10.3
Date: Sun, 03 Aug 2025 17:41:53 +0000
Message-ID: <426784.c3148595343@nixpkgs.nixlore.dev>
In-Reply-To: <426784@nixpkgs.nixlore.dev>
References: <426784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426784#issuecomment-3148595343
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that 6.14 which was still supporting OpenRazer 3.10.1 was removed which require users to choose either drop driver support or roll-back to LTS 6.12 .
> 
> Is there anything blocking this merge? Or maybe someone can suggest overlay style patch to use until this merged or next NixOS release?

Not sure if useful, but here is the small overlay I am using for one month :  (for linux zen)
``` nix
  nixpkgs.overlays = [
    (final: prev: let
      override = finalAttrs: prevAttrs: {
        version = "3.10.3";
        src = prevAttrs.src.override {
          tag = "v${finalAttrs.version}";
          hash = "sha256-M5g3Rn9WuyudhWQfDooopjexEgGVB0rzfJsPg+dqwn4=";
        };
      };
    in {
      linuxPackages_zen = prev.linuxPackages_zen.extend (_: lpprev: {
        openrazer = lpprev.openrazer.overrideAttrs override;
      });
    })
  ];
```

(**edit**: I removed an unnecessarry line that I just noticed, see comment history)
(not sure if I’m the source or if I took this somewhere else)
