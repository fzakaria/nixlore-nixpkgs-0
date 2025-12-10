From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: nix-copy-closure applies NIX_SSHOPTS after default values nullifying users custom options
Date: Wed, 10 Dec 2025 13:08:53 +0000
Message-ID: <463271.c3637018737@nixpkgs.nixlore.dev>
In-Reply-To: <463271@nixpkgs.nixlore.dev>
References: <463271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463271#issuecomment-3637018737
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi [@thiagokokada](https://github.com/thiagokokada), is it possible that this is still an issue? I am facing it in `25.11.20251206.d9bc5c7`
>
> $ NIX_SSHOPTS="blabla" nixos-rebuild switch --flake .#ischia --target-host someuser@somehost --sudo --debug
> debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '.#nixosConfigurations."ischia".config.system.build.nixos-rebuild', '--no-link'], kwargs={'stdout': -1}, extra_env=None
> debug: nixos_rebuild.process: captured output with stdout='/nix/store/vvfclqlzrwsbmk015rwysvqrp7dmir03-nixos-rebuild-ng-25.11\n', stderr=None
> building the system configuration...
> debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '.#nixosConfigurations."ischia".config.system.build.toplevel', '--no-link'], kwargs={'stdout': -1}, extra_env=None
> debug: nixos_rebuild.process: captured output with stdout='/nix/store/s4zqwv8s7xrbpm1hc7411bqis4x5f064-nixos-system-ischia-25.11.20251124.a320ce8\n', stderr=None
> debug: nixos_rebuild.process: calling run with args=['nix-copy-closure', '--to', 'someuser@somehost', PosixPath('/nix/store/s4zqwv8s7xrbpm1hc7411bqis4x5f064-nixos-system-ischia-25.11.20251124.a320ce8')], kwargs={}, extra_env={'NIX_SSHOPTS': 'blabla -o ControlMaster=auto -o ControlPath=/tmp/nixos-rebuild.k0fl_ync/ssh-%n -o ControlPersist=60'}

We have a test checking for this particular case so I would say that it is unlikely. Also this commit is definitely in `release-25.11` branch:

https://github.com/user-attachments/assets/b49e0944-3920-47ba-95f7-cd09ec833611
