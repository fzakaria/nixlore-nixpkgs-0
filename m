From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qbittorrent: nonempty `serverConfig` silently triggers legacy default mode
Date: Sat, 09 May 2026 01:32:14 +0000
Message-ID: <516998.c4410977449@nixpkgs.nixlore.dev>
In-Reply-To: <516998@nixpkgs.nixlore.dev>
References: <516998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516998#issuecomment-4410977449
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess in theory we could track additions to the changedDefaults[] somehow. But, given that it's been over 5 years since the last addition, it seems way more reasonable to me to just seed BitTorrent/Session/QueueingSystemEnabled = false via lib.mkDefault. That would be enough to block the legacy default from overwriting it.

Agree, though we would need to do so properly to not mess with users expecting it to be enabled, my first assumption is that it'd be fairly important though not immediately noticeable.

>  I'm not necessarily against making a breaking change. As long as we communicate it clearly in the release notes etc.

Agree, assuming we first check `serverConfig` isn't empty as suggested above.

a test might be helpful here, just comparing to the result of qbittorrent left to make the initial config, in case upstream does ever add another change like this.
