From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Sun, 27 Sep 2026 15:38:37 +0000
Message-ID: <547296.c5857304477@nixpkgs.nixlore.dev>
In-Reply-To: <547296@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#issuecomment-5857304477
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I see the problem here. It's trying to run proton directly which NixOS is unable to do: https://github.com/ChrisDKN/Amethyst-Mod-Manager/blob/40f20f10885397f14630563988c47165b1e8feb5/src/Utils/wine/protontricks.py#L928-L935. Will see if there's a workaround for this.

Went ahead and made the command it forms for Steam use `steam-run` instead of `python` as the workaround for now. The installer seems to work now.
