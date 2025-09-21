From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/rutorrent: rutorrent rpc freezes
Date: Sun, 21 Sep 2025 13:29:28 +0000
Message-ID: <444923.c3315997028@nixpkgs.nixlore.dev>
In-Reply-To: <444923@nixpkgs.nixlore.dev>
References: <444923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444923#issuecomment-3315997028
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also maybe try not to share the xmlrpc with for example lidarr or radarr or such software nor expose it over the network while rutorrent is using it directly. As **to my knowledge** rtorrent doesn't support multiple things connecting to the rpcsock at the same time. 

If you want to have other software access rtorrent though [PluginHTTPRP](https://github.com/Novik/ruTorrent/wiki/PluginHTTPRPC) exists and is pretty neat! If you want to use it make sure to not use `/RPC2` or whatever it was previously exposed as but instead use `/plugins/httprpc/action.php` (I tested this in transdroid and I've been told it also works in the *rarr suites which is usually what people connect to rtorrent other than rutorrent ig)
