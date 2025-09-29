From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bolt-launcher: fix notifications
Date: Mon, 29 Sep 2025 17:23:01 +0000
Message-ID: <447213.c3348151643@nixpkgs.nixlore.dev>
In-Reply-To: <447213@nixpkgs.nixlore.dev>
References: <447213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447213#issuecomment-3348151643
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, libnotify does not even seem to actually be listed on the repo as a dependency..? Perhaps this is something that Adamcake omitted. Regardless, good catch and thanks a lot for your last PRs 🙏🏻

AFAIK we have this issue due to FHS sandboxing, the AUR package doesn't have this problem and the Flatpak (which I used before this package) also doesn't. 

After some searching I actually found out this is the solution Adam used in the Flatpak: https://github.com/Adamcake/Bolt/issues/8#issuecomment-1839907337

We can see here that the Runelite flatpak also bundles libnotify:

https://github.com/flathub/net.runelite.RuneLite/blob/master/net.runelite.RuneLite.json
