From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: `--builders ""` gets passed to `nix build` wrong (fails)
Date: Sun, 16 Nov 2025 23:23:42 +0000
Message-ID: <462408.c3539472053@nixpkgs.nixlore.dev>
In-Reply-To: <462408@nixpkgs.nixlore.dev>
References: <462408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462408#issuecomment-3539472053
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I'm really sorry for causing such a noise, I just realized this is somehow only happening with zsh, only sometimes, and only with my .zshrc, not if I skip loading it. 

I just confirmed this with `--debug` as well. When it works, the output is:
```
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/home/marco/nixos#nixosConfigurations."kirschbaum".config.system.build.toplevel', '--log-format', 'internal-json', '--builders', ''], kwargs={'stdout': -1}, extra_env=None
```

when it doesn't it was:
```
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/home/marco/nixos#nixosConfigurations."kirschbaum".config.system.build.toplevel', '--log-format', 'internal-json', '--builders', '""'], kwargs={'stdout': -1}, extra_env=None
```

There must be something wrong on my end, I guess a ZSH update broke something for me.

I'll be making sure to test with a clean environment next time I report a bug like this :/
