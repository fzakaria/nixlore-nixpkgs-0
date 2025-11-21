From: "nickthegroot" <nickthegroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playball: init at 3.2.0
Date: Fri, 21 Nov 2025 04:36:32 +0000
Message-ID: <449374.c3561360701@nixpkgs.nixlore.dev>
In-Reply-To: <449374@nixpkgs.nixlore.dev>
References: <449374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449374#issuecomment-3561360701
X-GitHub-Login: nickthegroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff looks fine. Tested the basic functionality of the binary and it works.
> 
> It seems that the resultant package has many `.ts` files that I suppose are not useful at runtime. Maybe it can be debloated a bit?

Thanks for the review @UlyssesZh! Apologies for not responding earlier, been wrapped up in other things. Where are the `.ts` files you're referring to? I tried looking at the resulting package and couldn't find any after building with `nix-build -A playball` as earlier recommended.

```
result/
├── bin
│   └── playball
└── lib
    └── node_modules
        └── playball
            ├── bin
            │   └── playball.js
            ├── dist
            │   ├── cli.js
            │   ...snip
            │   └── utils.js
            ├── LICENSE
            ├── node_modules
            │   ├── @babel
            │    ...snip
            │   └── xdg-basedir
            ├── package.json
            └── README.md
```

Admittedly there are some inside the `node_modules/playball/node_modules/` directory, although they all seem to be from upstream dependencies. Wouldn't you expect those to be included in the resulting build?
