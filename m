From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking: nixos-rebuild switch fails with useNetworkd
Date: Wed, 03 Sep 2025 21:15:09 +0000
Message-ID: <439934.c3250830668@nixpkgs.nixlore.dev>
In-Reply-To: <439934@nixpkgs.nixlore.dev>
References: <439934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439934#issuecomment-3250830668
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd-networkd-wait-online.service` is how systemd-networkd implements the `network-online.target`. It's probably being started because you have some service with a `Wants=network-online.target` dependency.

Before switching, you were either using the NetworkManager equivalent or dhcpcd.

I can't say why it's timing out, but yes, this is likely harmless on a desktop: I doubt there's anything critical requiring network access to start, unless you have a network filesystem.
