From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nsswitch: Resolution of MDNS/LLMNR domain names often returns invalid addresses
Date: Sun, 09 Aug 2026 23:24:31 +0000
Message-ID: <550640.c5234386026@nixpkgs.nixlore.dev>
In-Reply-To: <550640@nixpkgs.nixlore.dev>
References: <550640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550640#issuecomment-5234386026
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I skimmed through systemd-resolved and it seems logical and intended that they would also consider link-local IPv6s for mDNS, it is [consistent with their comments](https://github.com/systemd/systemd/blob/6b0ae4b168d7f46ddf724aa17d8235d45badf9c8/src/resolve/resolved-link.c#L698-L707) and also the issue I linked. and as a user I also find it desirable / useful, as it would work even if those boxes didn't have [compatible] IPv4s. It's just that thanks to the nscd situation these LL addresses can never work, except if they were to ask via the D-Bus interface which does include link information
