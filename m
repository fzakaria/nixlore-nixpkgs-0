From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prisma, prisma-engines: 6.18.0 -> 7.0.1
Date: Sat, 13 Dec 2025 13:23:14 +0000
Message-ID: <467188.c3649411168@nixpkgs.nixlore.dev>
In-Reply-To: <467188@nixpkgs.nixlore.dev>
References: <467188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467188#issuecomment-3649411168
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My understanding is that Prisma 7 deprecated environment variables such as ‘PRISMA_SCHEMA_ENGINE_BINARY’ which is used in a few places in nixpkgs to stop prisma trying to download bins at build time.

This is not entirely correct. `PRISMA_SCHEMA_ENGINE_BINARY` still exists and needs to be used in nixpkgs because there still is a native schema engine binary used by the CLI (i.e. `prisma` package in nixpkgs).

`@prisma/client` doesn't depend on any native binaries anymore, all remaining Rust code used at run time is compiled to WebAssembly and much of the logic has been moved to JS completely, so the `PRISMA_QUERY_ENGINE_BINARY`/`PRISMA_QUERY_ENGINE_LIBRARY` env vars don't exist anymore indeed.

`PRISMA_FMT_BINARY` was removed years ago from Prisma ORM and the `prisma-fmt` binary which is still built here in nixpkgs is not used by Prisma in any way. The crate itself is just legacy tech debt, no one has taken the time to update some tests in the prisma-engines repo that rely on it. It should be just dropped, there's no reason to ship it in nixpkgs. The Prisma CLI commands and the language server have been relying on a WebAssembly module and not the `prisma-fmt` binary for two or three years already.
