From: "OptimoSupreme" <OptimoSupreme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: ensure gnome can find gdm gsettings schema
Date: Fri, 09 Oct 2026 03:57:01 +0000
Message-ID: <568876.c6073954078@nixpkgs.nixlore.dev>
In-Reply-To: <568876@nixpkgs.nixlore.dev>
References: <568876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568876#issuecomment-6073954078
X-GitHub-Login: OptimoSupreme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @kanru, thanks for this. I hit the same bug and opened #561427 for it in September, at first also as a GDM module change (`environment.sessionVariables.XDG_DATA_DIRS` with gdm's schema dir). In review, @jtojnar suggested not going through the module and putting it in the gnome-control-center wrapper instead, which already does the same for mutter: https://github.com/NixOS/nixpkgs/pull/561427#issuecomment-5593272370

That PR got closed when I deleted my fork, so the package-side version is now open again at #571973 (same commit, tested on 26.05). I wrote up the comparison between the two approaches there. It would be good to converge on one; happy to discuss here or there.
