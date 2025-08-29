From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.tests.postgresql.postgresql-backup-all: fix random dump
Date: Fri, 29 Aug 2025 20:07:16 +0000
Message-ID: <433969.c3238132170@nixpkgs.nixlore.dev>
In-Reply-To: <433969@nixpkgs.nixlore.dev>
References: <433969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433969#issuecomment-3238132170
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO it would be reasonable to break the promise as the likelihood of this causing a breakage is low.

Looks like this was a bad assessment. The default value of `pgdumpOptions` is `-C`, so this will break by default :/ See https://github.com/NixOS/nixpkgs/issues/438277

I guess the least confusing way forward is to create a separate option for this. Alternatively we could change the default depending on if dump all is used, but that seems smelly
