From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prefetch-npm-deps: allow multiple lockfiles cached to a single cache
Date: Mon, 27 Jul 2026 14:12:40 +0000
Message-ID: <471535.c5092430648@nixpkgs.nixlore.dev>
In-Reply-To: <471535@nixpkgs.nixlore.dev>
References: <471535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471535#issuecomment-5092430648
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From @Chaostheorie 's review on the locking behavior on my draft PR:
> [... As far as I can tell you actually do need the locks, a Mutex might be an appropriate choice depending on iff you expect bucket conflicts and how they will occur. This is also why your LLM generated the comment `Serialise upserts to the same bucket file across rayon threads.`. ...](https://github.com/NixOS/nixpkgs/pull/545734#discussion_r3652080585)

That raises a question, which sent me down a bit of a rabbit hole: The [concurrency wasn't introduced by my PR](https://github.com/NixOS/nixpkgs/blob/a9c6e2e9bb16d450a2ee246d071df3c37d93d3bd/pkgs/build-support/node/prefetch-npm-deps/src/main.rs#L145), so why don't we need a lock right now? (spoiler alert, we actually do)

- Current implementation (mostly) works, because we [open bucket files in `O_APPEND` mode](https://github.com/NixOS/nixpkgs/blob/a9c6e2e9bb16d450a2ee246d071df3c37d93d3bd/pkgs/build-support/node/prefetch-npm-deps/src/cacache.rs#L132), and posix write(2) has a clause, that can replace a lock around open and write: [If the O_APPEND flag of the file status flags is set, the file offset shall be set to the end of the file prior to each write and no intervening file modification operation shall occur between changing the file offset and the write operation.](https://pubs.opengroup.org/onlinepubs/9699919799/functions/write.html)
- however, the [metadata read](https://github.com/NixOS/nixpkgs/blob/a9c6e2e9bb16d450a2ee246d071df3c37d93d3bd/pkgs/build-support/node/prefetch-npm-deps/src/cacache.rs#L138) between open and write (for the separator behavior) isn't covered by this guarantee (besides rust also not guaranteeing a single system-call for each `write!`). So that would have led to corruption in rare cases.

So fixing this properly may also fix the single-repo use case. And I think ideally, we'd base our locking scheme on `flock(2)`, in such a way as to protect parallel runs of the tool as well.
