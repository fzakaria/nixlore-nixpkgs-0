From: "cesarandreu" <cesarandreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yacreader: use libarchive decompression backend for RAR5 support
Date: Thu, 18 Jun 2026 01:19:58 +0000
Message-ID: <532829.c4736964495@nixpkgs.nixlore.dev>
In-Reply-To: <532829@nixpkgs.nixlore.dev>
References: <532829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532829#issuecomment-4736964495
X-GitHub-Login: cesarandreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've squashed and edited the commits to follow the appropriate disclosures and guidelines.

I prepared a build on x86_64-linux, I confirmed that my comic file is using RAR 5:
```sh
$ unrar v comic.cbr

UNRAR 7.21 freeware      Copyright (c) 1993-2026 Alexander Roshal

Archive: comic.cbr
Details: RAR 5

[...]
```

I ran the following command to make sure that YACReader can open the RAR 5 .cbr comic as expected:
```sh
$ ./result/bin/YACReader ~/Downloads/comic.cbr
DEBUG 2026-06-17T21:19:06.199 opening archive: "/home/cesarandreu/Downloads/comic.cbr"
DEBUG 2026-06-17T21:19:06.202 # of pages in archive: 35
DEBUG 2026-06-17T21:19:06.202 closing archive.
DEBUG 2026-06-17T21:19:06.202 called getAllData: [ QList(0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34) ]
DEBUG 2026-06-17T21:19:06.202 asked for index [ 0 ] less than position [ 35 ]. reopening archive.
DEBUG 2026-06-17T21:19:06.203 closing archive.
DEBUG 2026-06-17T21:19:06.203 opening archive: "/home/cesarandreu/Downloads/comic.cbr"
DEBUG 2026-06-17T21:19:06.203 current pos = [ 0 ] seeking to [ 0 ]
DEBUG 2026-06-17T21:19:07.703 closing archive.
WARN  2026-06-17T21:19:12.056 QThread::wait: Thread tried to wait on itself
```
