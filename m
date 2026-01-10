From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pyzstd:_0.18.0_=E2=86=92_0.19.1?=
Date: Sat, 10 Jan 2026 09:43:34 +0000
Message-ID: <478390.c3732305754@nixpkgs.nixlore.dev>
In-Reply-To: <478390@nixpkgs.nixlore.dev>
References: <478390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478390#issuecomment-3732305754
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also: I went and checked the [project's homepage](https://pyzstd.readthedocs.io) to see if `meta.description` should be reworded - now that the project is no longer bindings for the C library.

Upstream's summary is now:

> The pyzstd module provides classes and functions for compressing and decompressing data using [Zstandard](http://www.zstd.net) (or zstd for short) algorithm.
> 
> The API style is similar to Python's bz2/lzma/zlib modules.

---

While looking I noticed:

> In version 0.19.0, `pyzstd` became a pure-Python package by using the `compression.zstd` module internally.
> 
> Recommendations:
> - **New projects**: use the standard library [`compression.zstd` module][compression.zstd], with [`backports.zstd`][backports.zstd] as a fallback for older Python versions.
> - **Existing projects**: consider [migrating to the standard library implementation](./stdlib.md).


[On GitHub](https://github.com/Rogdham/pyzstd#pyzstd) they have a similar notice:

> The `pyzstd` module provides Python support for [Zstandard](http://www.zstd.net), using
> an API style similar to the `bz2`, `lzma`, and `zlib` modules.
> 
> > [!WARNING]
> >
> > Zstandard is now natively supported in Python’s standard library via the
> > [`compression.zstd` module][compression.zstd]. For older Python versions, use the
> > [`backports.zstd` library][backports.zstd] as a fallback.
> >
> > We recommend new projects to use the standard library, and existing ones to consider
> > migrating.
> >
> > `pyzstd` internally uses `compression.zstd` since version 0.19.0.
> >
> > See [`pyzstd`'s documentation][doc] for details and a migration guide.


Is this something we should be including in `meta.longDescription` and/or a release note?
