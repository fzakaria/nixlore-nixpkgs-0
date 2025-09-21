From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: `nix store optimise` breaks wine
Date: Sun, 21 Sep 2025 04:21:35 +0000
Message-ID: <444543.c3315489344@nixpkgs.nixlore.dev>
In-Reply-To: <444543@nixpkgs.nixlore.dev>
References: <444543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444543#issuecomment-3315489344
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit puzzled about this report: I have been using wine with nix.optimise.automatic on NixOS for almost a decade and never noticed any problem.

you have to be quite unlucky, and the application you run has to load the affected dlls _and_ behave in a certain way for this to happen. this Inquisitor game is kinda like a perfect storm (btw I don't play this, I was looking into a bug report).

i checked all my wine dlls, `winealsa.drv` and `winepulse.drv` are literally the only ones that are deduplicated.
