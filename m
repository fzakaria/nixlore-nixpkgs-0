From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchtorrent: fix single-file torrents
Date: Sat, 07 Mar 2026 22:47:43 +0000
Message-ID: <497402.c4017578156@nixpkgs.nixlore.dev>
In-Reply-To: <497402@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402#issuecomment-4017578156
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit more digging on the webseed front implies Transmission at least _does_ support webseeds, but there are two competing standards: "GetRight" and "BEP-17" (source: https://github.com/qbittorrent/qBittorrent/discussions/17884).  Looks like Transmission supports the BEP-17 version, and Internet Archive -- where I'd been looking -- requires the GetRight version.

Which implies one should be able to create a .torrent file for a single small static file with a BEP-17 web seed -- perhaps something like https://raw.githubusercontent.com/NixOS/nixpkgs/3d82431ec4b51262989559b821b83abe4a9f6dbd/COPYING -- and use that to test the behaviour...
