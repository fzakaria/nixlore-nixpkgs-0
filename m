From: "joshperry" <joshperry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.BerkeleyDB: db4 pin (26.05) breaks existing db-5.3 data on Linux, e.g. postgrey fails to start
Date: Sat, 21 Nov 2026 22:42:48 +0000
Message-ID: <577940.c7070373031@nixpkgs.nixlore.dev>
In-Reply-To: <577940@nixpkgs.nixlore.dev>
References: <577940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577940#issuecomment-7070373031
X-GitHub-Login: joshperry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see why we can't do both. For long term maintenance, having more guarantees is better. Errors will always crop up and having the snapshot take place before an activation catches them all.
> 
> My initial use case is when a deploy upgrades a few apps at the same time. Say app A does a database migration and do not handle downgrades (Nextcloud for example). But then app B fails to start successfully, a rollback is not possible anymore as the rolling back would "fix" app B but now app A would not be able to start. Rolling back the DB and app state with a ZFS snapshot saves me from that tricky situation.

The problem I see is that if we start relying on snapshots to protect rollback functionality, the nixpkgs devs will get more and more loose with being cognizant about properly setting state versions, then at that point it's not a "why can't we do both" and instead becomes "only snapshots get you deterministic rollbacks" which is a completely different thing alltogether.

If a user wants to snapshot in order to protect themselves from poorly considered nixpkgs changes, that's one thing, but making it the defacto path for handing rollbacks makes it a completely different system.
