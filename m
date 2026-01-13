From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] various: remove from xorg namespace
Date: Tue, 13 Jan 2026 00:49:46 +0000
Message-ID: <478700.c3741268988@nixpkgs.nixlore.dev>
In-Reply-To: <478700@nixpkgs.nixlore.dev>
References: <478700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478700#issuecomment-3741268988
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original motivation of why i started moving xorg packages to by-name was https://github.com/NixOS/nixpkgs/pull/322521 aka to add licensing and other meta information to xorg packages.
I then realized that to add licensing information, I had to literally override every xorg package, so I decided that the auto generated packages aren't useful anymore.

Moreover xorg has no right to be a package set.
Other package sets make sense because they are packages belonging to a specific program like plugins (e.g. `fishPlugins` `vimPlugins`).
The only connection the xorg packages have is that they are maintained by x.org.
I see removing the xorg package set as an extension of simple package paths.

One could argue that xorg drivers should get their own package set, which would make a lot of sense if we consider that we maybe want to support forks of xorg-server (like x11Libre) in the future.
