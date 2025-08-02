From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-serve-ng: fails to launch with core dump
Date: Sat, 02 Aug 2025 13:31:57 +0000
Message-ID: <429791.c3146503879@nixpkgs.nixlore.dev>
In-Reply-To: <429791@nixpkgs.nixlore.dev>
References: <429791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429791#issuecomment-3146503879
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You'd presumably need to change your `nixpkgs` input to my branch.

That would trigger a wholesale system rebuild, and without any online cache, my system won't handle it.

I settled for this:

```nix
services.nix-serve =
  let
    nixpkgs-429791 = pkgs.fetchFromGitHub {
      owner = "sternenseemann";
      repo = "nixpkgs";
      rev = "8ebda45";
      hash = "sha256-FXFAVTpCS6wZaLWicXpwu+wkoaQhHWreM1vORZsaDVY=";
    };
  in {
    enable = true;
    package = (import nixpkgs-429791 { system = "x86_64-linux"; }).nix-serve-ng;
    port = 5005;
    secretKeyFile = "/var/lib/nixos/magician-cache-key.sec";
  };
};
```

Unfortunately I couldn't find a way to get build architecture from within flakes, that's what held me back previously, so I just hard-coded it. Found the string for mine with `nix-shell -p nix-info --run "nix-info"`
