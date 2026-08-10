From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config: document more options
Date: Mon, 10 Aug 2026 12:33:41 +0000
Message-ID: <551094.c5240308279@nixpkgs.nixlore.dev>
In-Reply-To: <551094@nixpkgs.nixlore.dev>
References: <551094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551094#issuecomment-5240308279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another observation which I think makes this even more complicated:

Both before and after this commit this call returns true:

```
nix-repl> :p nixosConfigurations.magnesium.config.nixpkgs.config.allowUnfreePredicate pkgs.vault
true
```

BUT it just does not work when using nixos-rebuild :(

```
       error: Refusing to evaluate package 'vault-2.0.3' in /nix/store/wh7d4wxkmafvavcih7zbhrawnglvcynm-source/pkgs/by-name/va/vault/package.nix:70 because it has an unfree license (‘bsl11’)
       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "vault"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
```
