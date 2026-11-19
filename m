From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: set soname to libsqlite3.so.0
Date: Thu, 19 Nov 2026 08:38:52 +0000
Message-ID: <573565.c7004081516@nixpkgs.nixlore.dev>
In-Reply-To: <573565@nixpkgs.nixlore.dev>
References: <573565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573565#issuecomment-7004081516
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow, I completely skipped the message a month ago, sorry about that. To be clear, we do already produce all the files all the time, namely the exact version suffix, the `.0` and the no-suffixed file:
```console
$ nix build github:nixos/nixpkgs/c41f6c416ad0d777663ea3028951d31d123b939b#sqlite^out
$ ls -1 result/lib/
 libsqlite3.53.3.so
 libsqlite3.a
 libsqlite3.so ⇒ libsqlite3.so.3.53.3
 libsqlite3.so.0 ⇒ libsqlite3.so.3.53.3
 libsqlite3.so.3.53.3
 pkgIndex.tcl
```
(c41f6c416ad0d777663ea3028951d31d123b939b is my commit's parent)

The semantics is supposed to be that an exact version is an exact version (so far so good :p), a “major” version (in our case `.0`) is the latest exact version that provides a certain ABI version (sqlite's ABI never changed, so we're still at `.0`), and no version is the latest available version, meant for development purposes. When linking, the linker picks one of these files, but reads in this file the `soname` that it recommends, which, on traditional OSes, is going to be the ABI version, because that's the one that's both correct (preventing us from linking against a random ABI) but also loose (allowing for instance to receive updates of the underlying library as long as they respect the same ABI).

With Nix, those considerations because less relevant, granted. For me, they occurred as I was trying to build a binary in a Nix shell but run it on another machine. I understand if that is not a use-case that we want to support. I am just hoping that, since it does not seem to have any effect within a sheltered Nix environment, this patch would be fine if it made things slightly cleaner and slightly more pleasant outside that environment.
