From: "p-h" <p-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim/wrapper: move python3Env and rubyEnv from derivation attrs to passthru
Date: Thu, 18 Jun 2026 13:13:33 +0000
Message-ID: <532737.c4742279392@nixpkgs.nixlore.dev>
In-Reply-To: <532737@nixpkgs.nixlore.dev>
References: <532737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532737#issuecomment-4742279392
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I think I wasn't using the terminology properly. What I meant where the inputs of the neovim derivations which are not evaluated lazily:
```
# Before
% nix derivation show .#neovim | jq '.derivations.[].inputs.drvs | keys | map(select(contains("python")))'
[
  "39m14wmbzwr1xp58wqdlhkgqbhsd4b79-python3-3.13.13-env.drv"
]
~/src/nix/nixpkgs/.worktrees/neovim-rubyEnv-leak % nix derivation show .#neovim | jq '.derivations.[].inputs.drvs | keys | map(select(contains("ruby")))'
[
  "5i15pdmdvwwz9kkjj1xzbjza6xi39ksh-neovim-ruby-env.drv"
]
# After
% nix derivation show .#neovim | jq '.derivations.[].inputs.drvs | keys | map(select(contains("python")))'
[]
% nix derivation show .#neovim | jq '.derivations.[].inputs.drvs | keys | map(select(contains("ruby")))'
[]
```
