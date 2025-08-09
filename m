From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchtorrent: use free torrent file for tests
Date: Sat, 09 Aug 2025 10:48:03 +0000
Message-ID: <432091.rc2264660717@nixpkgs.nixlore.dev>
In-Reply-To: <432091.rc2264062798@nixpkgs.nixlore.dev>
References: <432091@nixpkgs.nixlore.dev> <432091.rc2264062798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432091#discussion_r2264660717
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtorrent/tests.nix b/pkgs/build-support/fetchtorrent/tests.nix
> @@ -1,47 +1,58 @@
> [...]
> -    url = "magnet:?xt=urn:btih:a88fda5954e89178c372716a6a78b8180ed4dad3&dn=The+WIRED+CD+-+Rip.+Sample.+Mash.+Share&tr=udp%3A%2F%2Fexplodie.org%3A6969&tr=udp%3A%2F%2Ftracker.coppersurfer.tk%3A6969&tr=udp%3A%2F%2Ftracker.empire-js.us%3A1337&tr=udp%3A%2F%2Ftracker.leechers-paradise.org%3A6969&tr=udp%3A%2F%2Ftracker.opentrackr.org%3A1337&tr=wss%3A%2F%2Ftracker.btorrent.xyz&tr=wss%3A%2F%2Ftracker.fastcast.nz&tr=wss%3A%2F%2Ftracker.openwebtorrent.com&ws=https%3A%2F%2Fwebtorrent.io%2Ftorrents%2F&xs=https%3A%2F%2Fwebtorrent.io%2Ftorrents%2Fwired-cd.torrent";
> -    hash = "sha256-OCsC22WuanqoN6lPv5wDT5ZxPcEHDpZ1EgXGvz1SDYo=";
> +    inherit hash;
> +    url = magnetUrl;
>      backend = "rqbit";
> -    inherit (wired-cd) meta;
> +    meta = sintel.meta // {
> +      broken = true;

I thought about that, but decided against it because the fetcher isn't broken, it just has different behaviour depending if it's using certain versions of rqbit.  I have no way of telling which behaviour people consider to be correct at present (and it could well be that different people have good reason to believe both behaviours to be correct).

Regardless, the test _is_ currently broken, because it's expecting behaviour that the fetcher doesn't currently provide.
