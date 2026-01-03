From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: easytag
Date: Sat, 03 Jan 2026 13:37:34 +0000
Message-ID: <476039.c3707061282@nixpkgs.nixlore.dev>
In-Reply-To: <476039@nixpkgs.nixlore.dev>
References: <476039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476039#issuecomment-3707061282
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing a `nix develop nixpkgs/nixpkgs-unstable#easytag` and `genericBuild`, then looking at the config.log I see

```
configure:18913: checking the id3lib version
configure:18938: gcc -o conftest -g -O2   conftest.c -lid3 -lstdc++  >&5
In file included from /nix/store/n2ykr1xa0cvs66bfrxiwsdgkkq1633in-id3lib-3.8.3/include/id3.h:32,
                 from conftest.c:28:
/nix/store/n2ykr1xa0cvs66bfrxiwsdgkkq1633in-id3lib-3.8.3/include/id3/globals.h:87:13: error: 'bool' cannot be defined via 'typedef'
   87 | typedef int bool;
      |             ^~~~
/nix/store/n2ykr1xa0cvs66bfrxiwsdgkkq1633in-id3lib-3.8.3/include/id3/globals.h:87:13: note: 'bool' is a keyword with '-std=c23' onwards
configure:18938: $? = 1
configure: program exited with status 1
configure: failed program was:
```
seems related to https://sourceforge.net/p/id3lib/bugs/215/
