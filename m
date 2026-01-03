From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Package.llm: build failure in tests
Date: Sat, 03 Jan 2026 13:37:45 +0000
Message-ID: <476258.c3707061362@nixpkgs.nixlore.dev>
In-Reply-To: <476258@nixpkgs.nixlore.dev>
References: <476258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476258#issuecomment-3707061362
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests started to fail after the update to Python 3.13.11 which bumps the bundled SQLite to version 3.51.1. The older 3.13.10 release is on SQLite version 3.50.4 and SQLite's release notes call out an optimization for joins with empty results that has already received correctness fixes between 3.51.0 and 3.51.1, so that might be the culprit. I'm not sure yet though whether this is a regression in SQLite and haven't seen an upstream ticket yet.

Edit: Opened a SQLite User Forum thread: https://sqlite.org/forum/forumpost/787796d66c => the regression was fixed upstream https://github.com/sqlite/sqlite/commit/904abc85cf264d50b0a0bbcbf36eaa7cccb379e1
