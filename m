From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qbittorrent: nonempty `serverConfig` silently triggers legacy default mode
Date: Fri, 08 May 2026 05:21:57 +0000
Message-ID: <516998.c4403583681@nixpkgs.nixlore.dev>
In-Reply-To: <516998@nixpkgs.nixlore.dev>
References: <516998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516998#issuecomment-4403583681
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's almost right. They introduced the mechanism all the way back in 2020 for version 4.3.0 [PR #11847](https://github.com/qbittorrent/qBittorrent/pull/11847) "Keep legacy defaults for existing users". It's a little weird because the PR introduced this list `changedDefaults[]`, the handling logic for it, and added `BitTorrent/Session/QueueingSystemEnabled` option to the list, but it seems like they [never touched the mechanism again](https://github.com/qbittorrent/qBittorrent/blob/master/src/app/upgrade.cpp#L600-L603). 

The logic flow seems to be:

- load `qBittorrent.conf`
  - If empty in memory, then the user is new, so choose current defaults
  - If non-empty in memory, then the user is old, so choose legacy defaults
- For any keys in `changedDefaults[]` but missing from `qBittorrent.conf`, write to disk whichever values were chosen

So in terms of scope this is technically hitting literally everyone with a non-empty `services.qbittorrent.serverConfig`. But also, it only affects `BitTorrent/Session/QueueingSystemEnabled` right now, so it's kind of a weird fluke that I even noticed this.

I guess in theory we could track additions to the `changedDefaults[]` somehow. But, given that it's been over 5 years since the last addition, it seems way more reasonable to me to just seed `BitTorrent/Session/QueueingSystemEnabled = false` via `lib.mkDefault`. That would be enough to block the legacy default from overwriting it. 

Technically that's a breaking change for the module though. Anyone currently running with queueing enabled because of this bug would have it turned off on next rebuild.
