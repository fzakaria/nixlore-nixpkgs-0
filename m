From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.BerkeleyDB: db4 pin (26.05) breaks existing db-5.3 data on Linux, e.g. postgrey fails to start
Date: Sat, 21 Nov 2026 22:39:34 +0000
Message-ID: <577940.c7070335473@nixpkgs.nixlore.dev>
In-Reply-To: <577940@nixpkgs.nixlore.dev>
References: <577940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577940#issuecomment-7070335473
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with you this should not be necessary, in an ideal world. That being said, I don't see why we can't do both. For long term maintenance, having more guarantees is better. Errors will always crop up and having the snapshot take place before an activation catches them all.

My initial use case is when a deploy upgrades a few apps at the same time. Say app A does a database migration and do not handle downgrades (Nextcloud for example). But then app B fails to start successfully, a rollback is not possible anymore as the rolling back would "fix" app B but now app A would not be able to start. Rolling back the DB and app state with a ZFS snapshot saves me from that tricky situation.
