From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealdb-surrealkv: init at 2.6.1
Date: Sun, 19 Apr 2026 16:04:25 +0000
Message-ID: <510806.c4276289306@nixpkgs.nixlore.dev>
In-Reply-To: <510806@nixpkgs.nixlore.dev>
References: <510806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510806#issuecomment-4276289306
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada,  I reworked the PR in the direction you suggested.

The implementation now lives in the original `surrealdb` package, and `surrealdb-surrealkv` is just a thin wrapper around the shared package function with a different backend selection.

I kept `pkgs.surrealdb` as the current RocksDB-backed build for compatibility, and I left the NixOS module defaults unchanged in this PR. So the goal here is not primarily to reduce review scope, but to make the packaging model correct without changing the existing public semantics at the same time.

I also did not package `surrealdb/surrealkv` itself here, since upstream `surrealkv` is now a library crate and that is orthogonal to the server backend split.
