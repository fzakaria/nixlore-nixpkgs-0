From: "MishowHD" <MishowHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanager/iwd: Wi-Fi with iwd backend not working after boot, requires manual restart of iwd+NetworkManager
Date: Wed, 16 Sep 2026 15:35:40 +0000
Message-ID: <551427.c5700163395@nixpkgs.nixlore.dev>
In-Reply-To: <551427@nixpkgs.nixlore.dev>
References: <551427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551427#issuecomment-5700163395
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spot on! I tested disabling `wantedBy` on `iwd.service` (`systemd.services.iwd.wantedBy = lib.mkForce [ ];`) so that NetworkManager handles starting iwd on-demand via D-Bus activation, and it completely solves the problem. I'm opening a PR to update `nixos/modules/services/networking/iwd.nix` to omit `wantedBy = [ "multi-user.target" ]` when `networking. networkmanager.enable && networking.networkmanager.wifi.backend == "iwd"`. Hoping it would fix the issue.
