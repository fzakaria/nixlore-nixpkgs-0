From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zammad: 6.5.2 -> 7.0.0
Date: Fri, 06 Mar 2026 14:48:52 +0000
Message-ID: <497156.c4012188479@nixpkgs.nixlore.dev>
In-Reply-To: <497156@nixpkgs.nixlore.dev>
References: <497156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497156#issuecomment-4012188479
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not look like `6.x.x` will be getting the security fixes, so we're unfortunately forced to backport this major release.

MySQL support was removed from the nixos module in 25.05, so that shouldn't be an issue:
> zammad has had its support for MySQL removed, since it was never working correctly and is now deprecated upstream. Check the [migration guide](https://docs.zammad.org/en/latest/appendix/migrate-to-postgresql.html) for how to convert your database to PostgreSQL.

We can't really do anything about the Slack and Twitter removals.

Elasticsearch isn't supported by the nixos module. If it has been setup manually, the index needs to be rebuilt manually. We can't do anything about this either. As far as I understand this should be pretty safe though, no data will be lost. The UX of Zammad will just be degraded until the index has been rebuilt.
