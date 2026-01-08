From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.fish: default useBabelfish to true
Date: Thu, 08 Jan 2026 20:54:13 +0000
Message-ID: <477302.c3725749244@nixpkgs.nixlore.dev>
In-Reply-To: <477302@nixpkgs.nixlore.dev>
References: <477302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477302#issuecomment-3725749244
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never thought to try enabling non-native shell hooks, but that's still a problem, and in more ways than one.

Not only does `programs.git.prompt.enable` use unsupported syntax, but `useBabelfish` is also broken for any hook that uses `source` as babelfish translates it to `babelfish < /path/to/file.sh | source` without an absolute path.
```
fish: Unknown command: babelfish
/etc/fish/interactiveShellInit.fish (line 3): 
babelfish < /nix/store/fryiyyhhilpqhx2wc4b6l5gnxc8w18rg-git-2.52.0/share/bash-completion/completions/git-prompt.sh | source
^~~~~~~~^
from sourcing file /etc/fish/interactiveShellInit.fish
        called on line 26 of file /etc/fish/config.fish
from sourcing file /etc/fish/config.fish
        called on line 43 of file /nix/store/pg5d5iv0p1db2ln7jq06pxs32l0hbzba-fish-4.3.3/etc/fish/config.fish
from sourcing file /nix/store/pg5d5iv0p1db2ln7jq06pxs32l0hbzba-fish-4.3.3/etc/fish/config.fish
        called during startup
