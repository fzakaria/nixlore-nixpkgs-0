From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.vectorchord: 0.4.2 -> 0.5.3
Date: Wed, 22 Oct 2025 17:23:59 +0000
Message-ID: <436031.c3433422950@nixpkgs.nixlore.dev>
In-Reply-To: <436031@nixpkgs.nixlore.dev>
References: <436031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436031#issuecomment-3433422950
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, since

> You must own the extension to use `ALTER EXTENSION`.[^1]

and

> The user who runs `CREATE EXTENSION` becomes the owner of the extension for purposes of later privilege checks[^2]

I suspect that if we run `CREATE EXTENSION` as the immich user we can let Immich handle all updates.
Though I'm not sure the immich user has permission to do so.

[^1]: https://www.postgresql.org/docs/current/sql-alterextension.html
[^2]: https://www.postgresql.org/docs/current/sql-createextension.html
