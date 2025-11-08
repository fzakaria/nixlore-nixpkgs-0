From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.fetchtorrent: verify and delete in postFetch
Date: Sat, 08 Nov 2025 17:08:45 +0000
Message-ID: <458193.c3506723522@nixpkgs.nixlore.dev>
In-Reply-To: <458193@nixpkgs.nixlore.dev>
References: <458193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458193#issuecomment-3506723522
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. I'm also seeing the error @roberth is seeing. I expect the issue is this line in the log:

    Failed opening torrent file `https://webtorrent.io/torrents/sintel.torrent'

That looks to me like the webtorrent.io link is broken.  The rqbit backend provides more useful error output here:

    ERROR rqbit: error adding "https://webtorrent.io/torrents/sintel.torrent": GET https://webtorrent.io/torrents/sintel.torrent returned 504 Gateway Timeout

It looks like https://webtorrent.io/ is just offline at the moment.

I don't think the failure is related to the PR in any way, but it does suggest that maybe the torrent file should be stored alongside the test rather than fetched from a web URI, given part of the point of Bittorent is to avoid a single site going down breaking the entire download process!
