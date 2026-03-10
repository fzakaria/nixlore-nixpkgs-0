From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.radicle: Update documentation
Date: Tue, 10 Mar 2026 15:20:34 +0000
Message-ID: <498543.c4032237516@nixpkgs.nixlore.dev>
In-Reply-To: <498543@nixpkgs.nixlore.dev>
References: <498543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498543#issuecomment-4032237516
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know I'm supposed to test or quality-check modules... I used
> 
> ```nix
> disabledModules = [ "services/misc/radicle.nix" ];
> imports         = [ ./modified-radicle.nix ];
> ```
> 
> and checked that my homelab's configs build, but I'd really want to know if there's a better way (also, a way to preview markdown descriptions as rendered by search.nixos.org wouldn't be bad).

To use it in your own repository, you can indeed use `disabledModules`,
but when it's a temporary test this may be easier to just
change `nixpkgs`'s location to a local fork, eg with `flake.nix`:
```
nix flake update nixpkgs --override-input nixpkgs git+file:///absolute/path/to/your/nixpkgs'?ref=your-branch&shallow=1' --allow-dirty
```

Just don't forget to refresh whenever you modify `your-branch`.
If you have multiple PRs in pending, `your-branch` can also be a so-called mega-merge of them.
For the automatic rebasing of that mega-merge I use `jj` (actually `jjui`'s 'M'-key to (re)set parents, and `jj edit`), because [Git is not yet there wrt. history malleability](https://lwn.net/Articles/1057561/).

To check that the manual is building I use:
```
nix -L build -f nixos/release-small.nix nixos.manual.x86_64-linux
firefox $(realpath result/share/doc/nixos/index.html)
```
You can put something alike in your `.git/hooks/pre-push`:
```
nix -L build --no-link -f nixos/release-small.nix nixos.manual.x86_64-linux
```

To test the service is working I use:
```
nix -L build -f. nixosTests.radicle
```
