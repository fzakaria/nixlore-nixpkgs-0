From: "kenshineto" <kenshineto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Sun, 25 Jan 2026 03:11:26 +0000
Message-ID: <480355.c3795882495@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3795882495
X-GitHub-Login: kenshineto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you are being a little hyperbolic. You need to consider that NixOS is not a "typical" Linux distribution. For example, you can't even run any dynamically linked binary you download, which is surely more "alienating" to new users than having to adjust the configuration produced by an eduroam wizard.

I don't think I'm really being hyperbolic. I understand that this may be a smaller issue in terms of everything going on with NixOS, but I don't think these situations are very comparable. The issue with "dynamically linked binaries" are well known with NixOS, and is expected when people come. Also most normal "typical" users who use nix install from a package manager. Many people who download NixOS don't really have the mindset of always download from the internet. This issue has thown off and annoyed many people I know who are not "typical" users.

> On the contrary, I think most distributions and even upstream projects are slowly but steadily using the systemd hardening features to make the software more secure by default. NixOS is actually not that great on the security side of things, compared to other distributions.

This is not true. NixOS is much farther in securing services than others. That is also not even including distros who dont use systemd, and run all of their services with root and without cgroups.

> Well, the fact that you have never been hacked doesn't mean the vulnerabilities aren't there or can be exploited.
> 
> wpa_supplicant is a decades old program, written in a memory unsafe language performing networking operations as root. Restricting it's attack surface is not useless.

Sure they may be issues, but regardless you are breaking peoples systems. Just because there may be an issue doesn't mean you can tell other people what to do. The entire thing about linux is choice and this is removing it.

> Ah, I just remembered: when using NetworkManager you should be able to switch from wpa_supplicant to iwd with `networking.networkmanager.wifi.backend`. The other backend is probably running unrestricted as root, so you shouldn't have this issue.

This may work, but that isnt a proper solution. Iwd may not work for some users, or, maybe, someone may just not want to use it. Which is perfectly and totally fine. They shouldnt be forced to use iwd because wpa_supplicant was borked. Also what is stopping iwd from being borked later if we keep this issue in?
