From: "ihaveamac" <ihaveamac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vanilla-wiiu: init at 0-unstable-2026-09-22
Date: Sun, 11 Jan 2026 17:05:51 +0000
Message-ID: <479026.c3735060372@nixpkgs.nixlore.dev>
In-Reply-To: <479026@nixpkgs.nixlore.dev>
References: <479026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479026#issuecomment-3735060372
X-GitHub-Login: ihaveamac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be worth adding a module, patch, or something for polkit configuration? Vanilla has an option to write a polkit rule/policy to allow executing `vanilla-pipe` as root. It normally attempts to write this to /usr/share/polkit-1.

I included the template files here: https://github.com/ihaveamac/nur-packages/tree/bec2f89030d720a7d1164941f3d56d9d6eb20825/pkgs/vanilla
com.mattkc.vanilla.policy needs to be edited to put the actual path to vanilla-pipe.

A systemd unit wouldn't be ideal in its current state because, when vanilla-pipe is running (even when not connected to a GamePad), it takes control of the wireless interface.

The polkit setup code, if it's needed: https://github.com/vanilla-wiiu/vanilla/blob/8e2f86712aba0e9020430dea9aea0a592375d380/pipe/linux/wpa.c#L1075
