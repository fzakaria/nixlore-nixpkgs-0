From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql17Packages.timescaledb_toolkit: could not access file "$libdir/timescaledb_toolkit": No such file or directory
Date: Wed, 15 Apr 2026 22:45:23 +0000
Message-ID: <508286.c4256166691@nixpkgs.nixlore.dev>
In-Reply-To: <508286@nixpkgs.nixlore.dev>
References: <508286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508286#issuecomment-4256166691
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I luckily reproduced this by installing an older version of the extension and then upgrading. It looks like this is a process that is documented as necessary when updating `timescaledb`.

This is a duplicate of https://github.com/NixOS/nixpkgs/issues/214367
Related upstream issue: https://github.com/timescale/timescaledb-docker-ha/issues/601
Relevant docs: https://www.tigerdata.com/docs/deploy/self-hosted/upgrades/minor-upgrade

tl;dr: `ALTER EXTENSION timescaledb UPDATE;` and restart should fix this

I'm going to follow up in the other ticket to see if it makes sense to run this automatically in `postgresql-update.service`.
