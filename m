From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: does not work with multiple explicit interfaces
Date: Tue, 09 Jun 2026 15:14:41 +0000
Message-ID: <529889.c4661209380@nixpkgs.nixlore.dev>
In-Reply-To: <529889@nixpkgs.nixlore.dev>
References: <529889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529889#issuecomment-4661209380
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the current config has the wrong model. instead of

I don't know, why do you need a separate configuration for each interface?

In the beginning the module didn't even create separate processes. The only reason for having separate services is so that each can bind to specific interface, so systemd will (re)start it automatically without [this convoluted code](https://github.com/NixOS/nixpkgs/blob/aa81e248a76bb3be664cda1db7859ed6eaf06788/nixos/modules/services/networking/wpa_supplicant.nix#L214).

In fact, I would like to create a single template unit and instantiate one service for each interface, rather than different units files. This used to not be possible declaratively from NixOS, but I think it can now be done with `systemd.user.units.<name>.overrideStrategy`.
