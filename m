From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/{shoko,shoko-webui}: fix to only use stable versions; nixos/shoko: fix linkFarm
Date: Mon, 05 Jan 2026 00:27:35 +0000
Message-ID: <476922.c3708580333@nixpkgs.nixlore.dev>
In-Reply-To: <476922@nixpkgs.nixlore.dev>
References: <476922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476922#issuecomment-3708580333
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the point of the linkfarm change? IIRC plugins worked for me.

I added a plugin and it refused to build, as the linkFarmFromDrvs function was incomplete (it was missing the `name` parameter). With this change it will also use the `lib` directory in `out` directory of the plugin, since `buildDotnetModule` will install the compiled dotnet library/program there.
