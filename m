From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: add Darwin app bundle support
Date: Mon, 25 May 2026 19:09:09 +0000
Message-ID: <521962.c4536591838@nixpkgs.nixlore.dev>
In-Reply-To: <521962@nixpkgs.nixlore.dev>
References: <521962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521962#issuecomment-4536591838
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some observations:

the game compiles fine and executing $out/bin/osu! does launch the game and play just fine (perf is also good) but the .app bundle seems broken ($out/lib should be in the .app bundle?)

```console
$ tree --depth=2 --icon=never ./result
result
├── Applications
│   └── osu!.app
├── bin
│   └── osu!
└── lib
    └── osu-lazer
```

also, running the game ($out/bin.osu!) creates a `~/` dir in cwd (i almost mistyped the escape and nuked my homedir lmaooo):

```console
$ tree --icon=never \~
~
└── Library
    └── 'Application Support'
        └── discord
            └── games
                └── 1216669957799018608.json
$ cat \~/Library/Application\ Support/discord/games/1216669957799018608.json
{ "command": "/nix/store/jsnwwazy69zmr2jif3z1zpci6rnvn76r-osu-lazer-2026.518.0/lib/osu-lazer/osu!" }
```

the file seem to be for discord rich presence
