From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/command-not-found: crashes with missing programs.sqlite on flake-based setups
Date: Sat, 03 Oct 2026 11:11:14 +0000
Message-ID: <564286.c5968599416@nixpkgs.nixlore.dev>
In-Reply-To: <564286@nixpkgs.nixlore.dev>
References: <564286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564286#issuecomment-5968599416
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some recent nixpkgs change made it so that dbPath is accessed/checked at eval time

is this why it's also duplicated in the store instead of being used as is?
```console
$ rg command-not-found /etc/zshrc
92:  '/nix/store/vygaiay9k2arx0n6zcy9zs7njaj7fl2k-command-not-found/bin/command-not-found' "$@"

$ rg programs.sqlite /nix/store/vygaiay9k2arx0n6zcy9zs7njaj7fl2k-command-not-found/bin/command-not-found
11:my $dbPath = "/nix/store/zyag7kpddbmjpl5l23n3nqc6a4hcl5pq-source/programs.sqlite";

$ rg command-not-found result/etc/zshrc
92:  '/nix/store/18an5qvm2m4xcv718ligd2nsbivdha8b-command-not-found/bin/command-not-found' "$@"

$ rg programs.sqlite /nix/store/18an5qvm2m4xcv718ligd2nsbivdha8b-command-not-found/bin/command-not-found
11:my $dbPath = "/nix/store/j25330nr7q2k3snbr52za38sb1slxmcf-programs.sqlite";
```
i updated from c043004d1c6985732bcc1cbc5a9c9aecbbb4e0f0 to c59305bab2065cfecc4944690d9eedbb56f3a9fa and already used channel tarballs instead of github ones for a while
