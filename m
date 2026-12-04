From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dhcpcd: bridge with `useDHCP = true` gets no lease when `networking.useDHCP = true`
Date: Fri, 04 Dec 2026 14:32:29 +0000
Message-ID: <595565.c7414485741@nixpkgs.nixlore.dev>
In-Reply-To: <595565@nixpkgs.nixlore.dev>
References: <595565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595565#issuecomment-7414485741
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dhcpcd seems to be working as intended: it will only configure physical interfaces unless they are explicitly added to dhcpcd.conf.

I guess we could make `networking.interfaces.*.useDHCP = true` generate a `"interface <interface>"` line. It's technically a breaking change but I doubt anyone would be doing this for interfaces they don't want DHCP on.

The only problem is that `interface <ifname>` starts a block, so it must be placed carefully to not change the meaning of the `networking.dhcpcd.extraConfig`.
