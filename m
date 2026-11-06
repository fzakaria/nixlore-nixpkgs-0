From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbera: 3.2.1 -> 3.3.0
Date: Fri, 06 Nov 2026 22:26:50 +0000
Message-ID: <584172.c6697387249@nixpkgs.nixlore.dev>
In-Reply-To: <584172@nixpkgs.nixlore.dev>
References: <584172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584172#issuecomment-6697387249
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you use the nixos module ? I wonder if it might need updating. I am just testing the server and for some reason it doesn't expose the folders and I get a whole bunch of warnings which make me wonder if it needs an update as well:

```
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25   info: The Web UI can be reached by following this link: http://192.168.1.9:49153
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25   info: IPv6 ULA/GLA: Server bound to: 2a01:e0a:1171:98c0:ca6f:930b:4487:a470:49154
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25   info: IPv6: Server bound to: redacted
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25   info: IPv4: Server bound to: 192.168.1.9:49153
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25   info: Initialising UPnP with interface: wlp2s0, port: 49153
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25   info: Loading 0 configuration items from database
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25   info: Configuration check succeeded.
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/server/protocolInfo/attribute::extend'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/server/protocolInfo'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/server/home'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/import/scripting/virtual-layout/import-script'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/import/scripting/playlist-script'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/import/scripting/common-script'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/import/online-content/YouTube/uploads/attribute::user'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/import/online-content/YouTube/uploads'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry
'/config/import/online-content/YouTube/standardfeed/attribute::time-range'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry
'/config/import/online-content/YouTube/standardfeed/attribute::feed'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/import/online-content/YouTube/standardfeed'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/import/online-content/YouTube/playlists/attribute::user'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/import/online-content/YouTube/playlists'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/import/online-content/YouTube/favorites/attribute::user'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/import/online-content/YouTube/favorites'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/import/online-content/YouTube/attribute::update-at-start'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/import/online-content/YouTube/attribute::refresh'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/import/online-content/YouTube/attribute::racy-content'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/import/online-content/YouTube/attribute::purge-after'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/import/online-content/YouTube/attribute::hd'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/import/online-content/YouTube/attribute::format'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/import/online-content/YouTube/attribute::enabled'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/import/autoscan/directory/attribute::recursive'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/import/autoscan/directory/attribute::mode'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found extra config file entry '/config/import/autoscan/directory/attribute::hidden-files'
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25   info: Validating configuration...
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25   info: Configuration load succeeded.
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found an Autoscan directory with invalid location!
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found an Autoscan directory with invalid location!
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found an Autoscan directory with invalid location!
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found an Autoscan directory with invalid location!
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found an Autoscan directory with invalid location!
2026-11-06 23:18 gerbera[894257]: 2026-11-06 23:18:25 warning: Found an Autoscan directory with invalid location!
```

this might be my config (though I had it working with minidlna/spritz).
