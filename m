From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/networking/wpa_supplicant.nix: failed to mkdir
Date: Sat, 06 Jun 2026 17:25:56 +0000
Message-ID: <528867.c4639834982@nixpkgs.nixlore.dev>
In-Reply-To: <528867@nixpkgs.nixlore.dev>
References: <528867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528867#issuecomment-4639834982
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ctrl_interface=DIR=/var/run/wpa_supplicant GROUP=wheel
> Removing the extraConfig line fixes this.

Yes, this is not supported anymore. wpa_supplicant must run under its own group and user. If you want to let a user control the daemon, add it to the `wpa_supplicant` group.
