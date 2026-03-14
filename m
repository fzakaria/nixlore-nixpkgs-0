From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Add option `randomizedOffset`
Date: Sat, 14 Mar 2026 21:18:56 +0000
Message-ID: <478737.c4061419316@nixpkgs.nixlore.dev>
In-Reply-To: <478737@nixpkgs.nixlore.dev>
References: <478737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478737#issuecomment-4061419316
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume this explains your suggested very large `example` value:

Exactly. The point is: I, as "me, personally", don't want to deal with having to stretch backup jobs manually over the day. That's why, I'd like to just plug in a large random offset and hope for the best. As this offset is only determined once (and my backups take max 2mins), it is stable.

Note that I explicitly, deliberately chose to *not* use `RandomizedDelaySec`, because that one is a) calculated each time and b) is not stable relative to machine reboots. `RandomizedOffset` calculates the offset once and keeps it stable, which is why the aforementioned reliance on RNJesus is fine: If it works today, it'll work tomorrow because the offsets don't change.
