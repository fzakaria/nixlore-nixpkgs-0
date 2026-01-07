From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: allow automatic creation of a local database
Date: Wed, 07 Jan 2026 17:17:45 +0000
Message-ID: <474570.c3719903080@nixpkgs.nixlore.dev>
In-Reply-To: <474570@nixpkgs.nixlore.dev>
References: <474570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474570#issuecomment-3719903080
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The most often used option is `database.createLocally`, and maybe we should go for that simply because it lets us extend rather than having to deprecate if we even want to add more options.

That could make sense. However, my main issue is with this being a boolean.

To me the confusing thing is that "create locally" should also switch from sqlite to postgres. Conceptually, sqlite is also local and it's also auto-created. Looking at the [docs](https://github.com/lldap/lldap/blob/main/docs/database_migration.md), we're supporting maria in addition to sqlite and postgres.

Maybe `database.createLocally` could be an enum, defaulting to `"sqlite"`, but also allowing `null`, `"postgres"` and `"maria"`. If set, it would then add database creation and ownership, as well as set a local db url. The generated db url would already naturally conflict with a manually set `database_url`, and maybe we could also add an instructive assertion on what to do in such cases.
