From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option: fails when flake.nix is not at the root of a local git repo
Date: Sun, 24 Aug 2025 15:42:06 +0000
Message-ID: <436214.c3218196645@nixpkgs.nixlore.dev>
In-Reply-To: <436214@nixpkgs.nixlore.dev>
References: <436214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436214#issuecomment-3218196645
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yep, that's nothing to do with nixos-option, that's how _nix_ works. `flake.nix` needs to be at the root.
> 
> You can use `nixos-option -F path:/where/ever` as a workaround.

That doesn't seem to work either, it results in:
```
       error: path '/nix/store/wl5hvyhqvzcx6bb68ymq4qzzj0s6x8ig-source/flake.nix' does not exist
```
(when run with `nixos-option -F path:/home/benley/full/path/to/flake.nix`, which does exist)

In any case, do you agree that it would make sense for `nixos-rebuild` and `nixos-option` to behave the same with regard to canonicalizing flake paths?
