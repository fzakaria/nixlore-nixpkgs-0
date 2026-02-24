From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Tue, 24 Feb 2026 00:11:20 +0000
Message-ID: <491086.c3948090744@nixpkgs.nixlore.dev>
In-Reply-To: <491086@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#issuecomment-3948090744
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qzylinra I've simplified the nix-update stuff to just `nix-update pana --version stable`. 

Instead of ` package_dir="$(git rev-parse --show-toplevel)/pkgs/by-name/pa/pana"` I'm now using `package_dir=${builtins.toString ./.}`. But I don't know if this is the right solution because I don't see it used in nixpkgs. It works tho. 
Maybe I could have tried some nix-instantiate stuff but I feel like that would be wrong.
I would much rather stick to the hardcoded path because that's the ultimate deterministic solution.

If this is not exactly what you had in mind, could you please educate me by commenting on code lines/blocks and suggesting exact code improvements because I'm out of ideas?

EDIT:

@qzylinra should I do this:

```
package_dir=$(nix eval --raw --file . pana.meta.position --apply 'pos: builtins.dirOf (builtins.head (builtins.split ":" pos))')
```
