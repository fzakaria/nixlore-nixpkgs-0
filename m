From: "nic11" <nic11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple packages are pinned to a vulnerable version of pnpm
Date: Tue, 30 Jun 2026 11:02:31 +0000
Message-ID: <536623.c4842677976@nixpkgs.nixlore.dev>
In-Reply-To: <536623@nixpkgs.nixlore.dev>
References: <536623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536623#issuecomment-4842677976
X-GitHub-Login: nic11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason @telometto's solution didn't work for me:
```
error: function 'anonymous lambda' called with unexpected argument 'pnpm_10_29_2'
```

Mine was to just overlay with another nixpkgs instance that is pinned to the previous nixos-unstable commit:
```nix
# flake:
  inputs.nixpkgs-hold.url = "github:NixOS/nixpkgs?ref=e73de5be04e0eff4190a1432b946d469c794e7b4";
  # (plus some machinery to pass it as pkgsExtra)
# config:
  nixpkgs.overlays = [
    (final: prev: {
      inherit (pkgsExtra.hold)
        # https://github.com/NixOS/nixpkgs/issues/536623
        vesktop  # https://nixpk.gs/pr-tracker.html?pr=536660
      ;
    })
  ];
```
