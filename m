From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ./maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh: nix-instantiate failing
Date: Wed, 07 Jan 2026 01:26:52 +0000
Message-ID: <477610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477610
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Original discussion](https://github.com/NixOS/nixpkgs/pull/475922#issuecomment-3707428498)

When I run [script](https://github.com/NixOS/nixpkgs/blob/haskell-updates/maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh) `./maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh` (and thus `regenerate-hackage-package.sh`) it results in the following error:
```
error: access to absolute path '/nix/var/nix/profiles/per-user/root/channels-2-link' is forbidden in restricted mode
```
This error comes from the `nix-instantiate` line. I believe this is due to my `NIX_PATH` environment variable. Even in the script's Nix shell (I put `echo $NIX_PATH` into the script to debug), I see my `NIX_PATH` as:
```
nixpkgs=flake:nixpkgs:/nix/var/nix/profiles/per-user/root/channels
```
Another person was unable to reproduce my error.

I can make the command work by tacking on `NIX_PATH=nixpkgs=. nix-instantiate <command>` but given someone couldn't reproduce my error, I raised this issue.

If the script works fine for you: what is your `NIX_PATH`?

I am on WSL2, using a flake and home-manager. Attached is my config.

[configuration-redacted.nix.txt](https://github.com/user-attachments/files/24462325/configuration-redacted.nix.txt)
[flake-redacted.nix.txt](https://github.com/user-attachments/files/24462327/flake-redacted.nix.txt)
[home-redacted.nix.txt](https://github.com/user-attachments/files/24462326/home-redacted.nix.txt)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477610
