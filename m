From: "smpl" <smpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amnezia-vpn: cant connect to amneziawg protocol
Date: Thu, 18 Sep 2025 21:20:06 +0000
Message-ID: <444094.c3309761405@nixpkgs.nixlore.dev>
In-Reply-To: <444094@nixpkgs.nixlore.dev>
References: <444094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444094#issuecomment-3309761405
X-GitHub-Login: smpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes that help to fix

```
{ pkgs, ... }:

let
  oldPkgs = import (builtins.fetchTarball {
    # version before increment amneziawg-go to 0.2.15 works correct
    url = "https://github.com/NixOS/nixpkgs/archive/40c7c335458e1a4a0a961f684d0395ff59a9b8ac.tar.gz";
    sha256 = "1i3l86zkir78a708y03vifm1h5azy37mnf1r32lgymswhby0sl42";

    # version increment amneziawg-go to 0.2.15 with problem on amnezia-vpn
    #url = "https://github.com/NixOS/nixpkgs/archive/c4cd60da526c4f883ffba96fdb8d29585af0b0f8.tar.gz";
    #sha256 = "09niklabnqln6207ny52f4q8ihan57cfdag9vqg4nljh8xm6g7fy";

  }) {};
in {
  programs.amnezia-vpn.enable = true;
  programs.amnezia-vpn.package = oldPkgs.amnezia-vpn;
}
```

exactly this commit is broken (checked)
