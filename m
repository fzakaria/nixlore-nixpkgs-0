From: "mikedlr" <mikedlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd/firefox: NixOS is bad at handling various memory overload situations; should be fixed in firefox, systemd and maybe other browsers; upstream bugs apply.
Date: Fri, 22 Aug 2025 08:33:51 +0000
Message-ID: <435587.c3213551455@nixpkgs.nixlore.dev>
In-Reply-To: <435587@nixpkgs.nixlore.dev>
References: <435587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435587#issuecomment-3213551455
X-GitHub-Login: mikedlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Frontear there are similar issues on other distributions but each of them is slightly different because it's in the detail of how the systemd package is configured and the Firefox package is installed. On some firefox crashes itself, on others it locks up the system and on yet others, if you configure the earlyoom daemon then things more or less work although you have to be careful to avoid that killing other important processes. Right now I'd believe Gentoo would be an example of a distribution where, with the default configuration, earlyoomd turned on, this problem will be avoided by default. 

Definitely I think the lack of an overall solution that's clearly correct for all distributions to base on is a problem for systemd, which is why I already opened this bug https://github.com/systemd/systemd/issues/38670 with systemd. 

A good approach to this bug might be giving comments and support to the systemd team so that they can help us fix this. I also think, but I'm not yet totally sure, that if we had systemd cgroups configured correctly so that browser tabs were automatically separated into their own cgroups, separate from the main browser process and were given more memory pressure so that they get killed before other processes on the system, this could be solved with the current version of systemd and some configuration files.
