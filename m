From: "jonhoo" <jonhoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtorrent: 0.16.22 -> 0.16.26
Date: Thu, 05 Nov 2026 15:59:41 +0000
Message-ID: <578402.c6662685809@nixpkgs.nixlore.dev>
In-Reply-To: <578402@nixpkgs.nixlore.dev>
References: <578402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578402#issuecomment-6662685809
X-GitHub-Login: jonhoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-ryantm / @thiagokokada note that https://github.com/rakshasa/rtorrent/releases/tag/v0.16.26 says:

> The last few cascading logging categories have been removed, replaced by errors, events and debug_trace.

But the NixOS module for rTorrent still includes

https://github.com/NixOS/nixpkgs/blob/2a124a09da733d3218564b01c401c0bc0f9be2a1/nixos/modules/services/torrent/rtorrent.nix#L179

Which doesn't work any more on 0.16.26 since `info` doesn't exist. See for example this change to the doc page on logging:

https://github.com/rakshasa/rtorrent/compare/v0.16.25...v0.16.26#diff-deebb0de6f7e88d21cce26697bf67556315401b88f854d6210743176311862a4
