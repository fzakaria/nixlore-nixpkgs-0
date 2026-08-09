From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nsswitch: Resolution of MDNS/LLMNR domain names often returns invalid addresses
Date: Sun, 09 Aug 2026 12:43:28 +0000
Message-ID: <550640.c5231580729@nixpkgs.nixlore.dev>
In-Reply-To: <550640@nixpkgs.nixlore.dev>
References: <550640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550640#issuecomment-5231580729
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, and for systemd-resolved in particular that patch wouldn't be enough, thanks to https://github.com/systemd/systemd/issues/19003. A patch like https://github.com/systemd/systemd/issues/19003#issuecomment-1442075947 would also be needed there, which would have the bonus of [also fixing apps that resolve through the DNS stub listener instead of through libc](https://github.com/systemd/systemd/issues/43332). (edit: an unintended consequence of the linked patch is that advertising the LL IPv6 to other machines is also disabled)
