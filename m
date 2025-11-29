From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/snapserver: Deprecated and broken config options
Date: Sat, 29 Nov 2025 11:25:28 +0000
Message-ID: <466173.c3591590376@nixpkgs.nixlore.dev>
In-Reply-To: <466173@nixpkgs.nixlore.dev>
References: <466173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466173#issuecomment-3591590376
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tcp option in snapcast has been deprecated in favor of tcp-control and tcp-streaming. Leaving this in makes it impossible to use the new non deprecated options.

https://github.com/NixOS/nixpkgs/pull/456004.

> The http.enabled option should default to true as it does in the [config file](https://github.com/badaix/snapcast/blob/2ddbdf8f9af897adbf542822dd45479b4d5bdad2/server/etc/snapserver.conf#L4). It is currently defaulted to false which makes things confusing

I disagree about enabling the optional HTTP server by default. It is documented here: https://search.nixos.org/options?channel=25.11&show=services.snapserver.settings.http.enabled&query=snapserver.

What about it is confusing? 

> The new [pipewire integration](https://github.com/badaix/snapcast/blob/2ddbdf8f9af897adbf542822dd45479b4d5bdad2/doc/pipewire-stream.md) does not currently work with this module because the systemd service must be a user service instead. I'm not sure if changing this would cause other issues though or if this should be a user configurable option

For user services I think home-manager is the correct place.
