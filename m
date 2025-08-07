From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pgbackrest: Default configuration issues
Date: Thu, 07 Aug 2025 16:14:39 +0000
Message-ID: <431640.c3164886137@nixpkgs.nixlore.dev>
In-Reply-To: <431640@nixpkgs.nixlore.dev>
References: <431640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431640#issuecomment-3164886137
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But.. they don't need to be solved. Because that kind of setup is quite pointless, isn't it?

pgBackRest provides point-in-time recovery, which is not available with “dump the db” backups. Especially if network speed is a bottleneck, it is imperative that archiving can be done on the same machine. The issue is with WAL archives, not the backups — it is completely reasonable not to have those traverse the network.

> I don't think we should support this scenario explicitly.

“Running both on the same machine” is the very first demo setup described in the pgBackRest user manual [here](https://pgbackrest.org/user-guide.html#quickstart):

```
[demo]
pg1-path=/var/lib/postgresql/16/demo

[global]
repo1-path=/var/lib/pgbackrest
```

If NixOS does not support the very first demo setup from the docs, this should be clearly documented and an alternative should be suggested.
For the record, I don’t believe there is a different way to backup a local PostgreSQL instance to S3 that supports PITR so if there is I’d be interested in learning.
