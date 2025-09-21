From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/rutorrent: rutorrent rpc freezes
Date: Sun, 21 Sep 2025 16:06:44 +0000
Message-ID: <444923.c3316089425@nixpkgs.nixlore.dev>
In-Reply-To: <444923@nixpkgs.nixlore.dev>
References: <444923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444923#issuecomment-3316089425
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder though if maybe it would be a good idea to expose the `*.max_open.*` settings:
> ```
> network.http.max_open.set = 50 
> network.max_open_files.set = 600 
> network.max_open_sockets.set = 3000
> ```
> via their own nixos options as by default https://github.com/NixOS/nixpkgs/blob/8ada0a723e3e75951c70709acdb9e3c192cfced0/nixos/modules/services/torrent/rtorrent.nix#L119 seems to more or less hardcode them unless you patch the module or override it using `mkForce`. Mostly because this seems like a quite important setting given it can make things using the rpc misbehave quite badly. Also trough giving it its own option one could increase the settings "visibility" and bring a little bit more awareness to the problems that would come from using the rather low default values
> 
> @thiagokokada what do you think about this?

Exposing those options looks good to me. I actually don't like when we arbitrary adds defaults that upstream doesn't ship exactly since this ends up causing issues like this, but since this defaults exists for a long time removing it is probably also not a good idea. So I am all for exposing those as options.
