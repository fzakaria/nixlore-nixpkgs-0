From: "RossBrunton" <RossBrunton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/matrix-appservice-discord: `nodeAppDir` missing error after update to 26.05
Date: Fri, 05 Jun 2026 10:23:24 +0000
Message-ID: <527654.c4630530642@nixpkgs.nixlore.dev>
In-Reply-To: <527654@nixpkgs.nixlore.dev>
References: <527654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527654#issuecomment-4630530642
X-GitHub-Login: RossBrunton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 26.05:
```
$ nix run nixpkgs#tree -- /nix/store/dagrnillkj5qwh0hc9ixcl47vf4c8gws-matrix-appservice-discord-4.0.0/ -L 4
/nix/store/dagrnillkj5qwh0hc9ixcl47vf4c8gws-matrix-appservice-discord-4.0.0/
├── bin
│   ├── matrix-appservice-discord
│   ├── matrix-appservice-discord-addbot
│   ├── matrix-appservice-discord-addRoomsToDirectory
│   ├── matrix-appservice-discord-adminme
│   ├── matrix-appservice-discord-chanfix
│   ├── matrix-appservice-discord-ghostfix
│   ├── matrix-appservice-discord-toolshelper
│   └── matrix-appservice-discord-userClientTools
└── lib
    └── node_modules
        └── matrix-appservice-discord
            ├── node_modules
            ├── src
            ├── test
            └── tools

9 directories, 8 files
```

A quick glance doesn't reveal any comparable directory.

However, the following does seem to work and produce (as far as I can tell) a functioning bridge:

```nix
    package = pkgs.matrix-appservice-discord.overrideAttrs(old: {
      passthru.nodeAppDir = "bin";
    });
```

So it looks like `bin` is sufficient for the path.
