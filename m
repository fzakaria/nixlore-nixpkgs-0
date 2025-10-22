From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.vectorchord: 0.4.2 -> 0.5.3
Date: Wed, 22 Oct 2025 16:45:35 +0000
Message-ID: <436031.c3433297004@nixpkgs.nixlore.dev>
In-Reply-To: <436031@nixpkgs.nixlore.dev>
References: <436031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436031#issuecomment-3433297004
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this causes
```
error: PostgresError: deserialization: bad version number; after upgrading VectorChord, please use REINDEX to rebuild the index.
```
for me.
According to https://docs.immich.app/administration/postgres-standalone/#updating-vectorchord we have to add something like
```
ALTER EXTENSION vchord UPDATE;
REINDEX INDEX face_index;
REINDEX INDEX clip_index;
```
to the NixOS module.
EDIT: Here's the PR: https://github.com/NixOS/nixpkgs/pull/454606
