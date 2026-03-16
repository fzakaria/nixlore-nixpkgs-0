From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.makeVimPackageInfo: add lua dependencies
Date: Mon, 16 Mar 2026 14:44:52 +0000
Message-ID: <500415.c4068201201@nixpkgs.nixlore.dev>
In-Reply-To: <500415@nixpkgs.nixlore.dev>
References: <500415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500415#issuecomment-4068201201
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can test in a repl: 

```
nix-repl> (neovimUtils.makeVimPackageInfo [ vimPlugins.telescope-nvim ]).luaDependencies
[
  «derivation /nix/store/xk47lhhagqsmc8w5nks9023gb805bn15-luajit-2.1.1741730670.drv»
  «derivation /nix/store/k86g2lzv8wq3rik2wj0ifyz0qg55wsxb-luajit2.1-plenary.nvim-scm-1.drv»
  «derivation /nix/store/yklpgz6qdsikxl47gsizd11a1gdrbg59-luajit2.1-luassert-1.9.0-1.drv»
  «derivation /nix/store/6g1dapdyahfprzyizpznrwpjgn7kgr6j-luajit2.1-say-1.4.1-3.drv»
]
```

there might be a need to purge the lua modules that are also vim plugins from the dependencies so we dont end up duplicating them (more a disk size issue than a runetime perf issue I think), can be done later.
