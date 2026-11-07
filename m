From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/immich: grant postgres superuser to immich role
Date: Sat, 07 Nov 2026 09:21:59 +0000
Message-ID: <575596.c6705000186@nixpkgs.nixlore.dev>
In-Reply-To: <575596@nixpkgs.nixlore.dev>
References: <575596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575596#issuecomment-6705000186
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO backups should be handled externally, not by Immich. Given this is a system-wide PostgreSQL, you should have a system-wide backup strategy and not something specific to Immich.

Reiterating: Backups aren't the thing that's broken, Immich is able to create backups just fine. What breaks is *restoring* a backup into the primary Postgres instance.

> I just don't think this should be the default nor encouraged.

I agree. On that note, we should also try to eliminate the other two instances of this in nixpkgs today.

> EDIT: also, the NixOS module takes care of everything else that requires the superuser permission already

Clearly, this is a miss. The docs I linked have a way to do this without superuser, but I'm not familiar enough to confidently make those changes here. As such, I'm happy closing this PR once a better solution is raised in its stead.
