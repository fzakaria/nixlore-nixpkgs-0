From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPnpmDeps: fetcherVersion 3 hash is not consistent on github actions runners
Date: Fri, 30 Jan 2026 12:49:02 +0000
Message-ID: <484013.c3823596342@nixpkgs.nixlore.dev>
In-Reply-To: <484013@nixpkgs.nixlore.dev>
References: <484013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484013#issuecomment-3823596342
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all of your research, I haven't dug much deeper into this than my last comment, some things that come to my mind:

> This appears to happen because another part of the program has already started adding things into the files/index directories before initStore finishes (perhaps due to high I/O load?). While testing this locally, init-store is finished before any other message is handled, so the hash of the derivation is correct.

Maybe running `stress --io` (or run it with `--hdd`/`--hdd-bytes`?) makes it more reproducible, even locally. Using a slower IO device could also help, you can specify another nix store, for example `nix build --store /path/to/slow/io/dir .#book-metadata-api.pnpmDeps`. I may try this later on my ancient HDD that even requires a power cable and currently it's just collecting dust :D

> An easy fix in nixpkgs would be to create all the missing directories before creating the tarball, but perhaps this should also be reported upstream? What do you think?

What do you mean by this exactly? If I understand correctly, the pnpm commands create those directories, how can we know which directories to create in advance? If we create `aa`, `ab`, ..., `ff`, seems like it can waste a small amount of storage, and would require introducing a `fetcherVersion = 4`.

From the above error it could be a race condition, maybe thread 1 tries to `stat` a path, which results in not found, thread 2 `stat`s with not found, thread 1 `mkdir`s which is success, thread 2 `mkdir`s which fails. In this case we should probably report it to upstream.
