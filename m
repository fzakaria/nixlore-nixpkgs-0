From: "husjon" <husjon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: set user defined NIX_SSHOPTS after SSH_DEFAULT_OPTS in nix-copy-closure
Date: Wed, 19 Nov 2025 21:00:45 +0000
Message-ID: <463281.c3554614889@nixpkgs.nixlore.dev>
In-Reply-To: <463281@nixpkgs.nixlore.dev>
References: <463281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463281#issuecomment-3554614889
X-GitHub-Login: husjon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing this so quickly @thiagokokada, now it's working as expected.

Here's a quick output showing it in action.

```sh
nix-shell:~/.cache/nixpkgs-review/pr-463281]$ zsh

.cache/nixpkgs-review/pr-463281 via ❄️  impure (review-shell)
❯   export NIXOS_REBUILD="$(pwd)/results/nixos-rebuild-ng-x86_64-linux/bin/nixos-rebuild-ng"

.cache/nixpkgs-review/pr-463281 via ❄️  impure (review-shell)
❯ cd ~/projects/nixos/nixos-servers

nixos-servers on  main [$!?] via ❄️  impure (nix-shell-env)
❯   export NIX_SSHOPTS=""; $NIXOS_REBUILD --target-host root@cache --flake ".#cache" test  # show that it asks for key when using default options
building the system configuration...
warning: Git tree '/home/husjon/projects/nixos/nixos-servers' is dirty
Confirm user presence for key ED25519-SK SHA256:bb4yV05fBvj954DVyOqU+4laiP2dj5X471pqweHX2hQ
User presence confirmed
copying 0 paths...
activating the configuration...
setting up /etc...
sops-install-secrets: Imported /etc/ssh/ssh_host_rsa_key as GPG key with fingerprint 2062be04eaf8c21273ffb2949287f6612525379b
sops-install-secrets: Imported /etc/ssh/ssh_host_ed25519_key as age key with fingerprint age14jwl2maj4d29z6fu2etttydwvkuvrlqwv8juu95kwdsj46dghyqs00kqnc
reloading user units for root...
restarting sysinit-reactivation.target
the following new units were started: NetworkManager-dispatcher.service
Done. The new configuration is /nix/store/lig85qlya8xrfwwgis3dx269alf0vkdg-nixos-system-cache-25.11.20251105.ffcdcf9

nixos-servers on  main [$!?] via ❄️  impure (nix-shell-env) took 6s
❯   export NIX_SSHOPTS="-o ControlPath=~/.ssh/controlmasters-%r@%h:%p -F /dev/null"

nixos-servers on  main [$!?] via ❄️  impure (nix-shell-env)
❯   $NIXOS_REBUILD --target-host root@cache --flake .#cache test
building the system configuration...
warning: Git tree '/home/husjon/projects/nixos/nixos-servers' is dirty
copying 0 paths...
activating the configuration...
setting up /etc...
sops-install-secrets: Imported /etc/ssh/ssh_host_rsa_key as GPG key with fingerprint 2062be04eaf8c21273ffb2949287f6612525379b
sops-install-secrets: Imported /etc/ssh/ssh_host_ed25519_key as age key with fingerprint age14jwl2maj4d29z6fu2etttydwvkuvrlqwv8juu95kwdsj46dghyqs00kqnc
reloading user units for root...
restarting sysinit-reactivation.target
the following new units were started: NetworkManager-dispatcher.service
Done. The new configuration is /nix/store/lig85qlya8xrfwwgis3dx269alf0vkdg-nixos-system-cache-25.11.20251105.ffcdcf9

nixos-servers on  main [$!?] via ❄️  impure (nix-shell-env)
❯
```
