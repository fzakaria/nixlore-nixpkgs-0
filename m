From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs on/for ppc64
Date: Sun, 16 Nov 2025 23:45:21 +0000
Message-ID: <458983.c3539487757@nixpkgs.nixlore.dev>
In-Reply-To: <458983@nixpkgs.nixlore.dev>
References: <458983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458983#issuecomment-3539487757
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was busy with other things, sorry for the late follow-up.

- `nodejs_20` fails in the same way `nodejs_22` does
- `nodejs_24` is *extra* borked, and fails due to a ppc64-specific address space limit that got dropped in V8. With https://chromium-review.googlesource.com/c/v8/v8/+/6563570 applied, it goes back to failing on the same `mksnapshot` call as the others
- ppc64le doesn't seem affected

It seems to at least *build* on Debian though, judging by https://github.com/nodejs/node/issues/58277 . I might try to peruse some other distros' packaging repos to figure out if they do anything differently… Or worst case, compare our vs Debian's `mksnapshot` under GDB to figure out where & why things go bad…
