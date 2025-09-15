From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lxd: remove packages and modules
Date: Mon, 15 Sep 2025 20:17:05 +0000
Message-ID: <441370.c3293771109@nixpkgs.nixlore.dev>
In-Reply-To: <441370@nixpkgs.nixlore.dev>
References: <441370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441370#issuecomment-3293771109
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval says it caused a few test eval regressions:

- `lxc.tests`:

```
$ nix build --no-link -f. lxc.tests
error:
       … while evaluating the attribute 'lxd'
         at pkgs/by-name/lx/lxc/package.nix:95:7:
           94|       lxc = nixosTests.lxc;
           95|       lxd = nixosTests.lxd.container;
             |       ^
           96|     };

       error: attribute 'lxd' missing
       at pkgs/by-name/lx/lxc/package.nix:95:13:
           94|       lxc = nixosTests.lxc;
           95|       lxd = nixosTests.lxd.container;
             |             ^
           96|     };
       Did you mean one of lxc, atd, lxqt, ly or mpd?
```

- `nftables.tests`:

```
$ nix build --no-link -f. nftables.tests
error:
       … while evaluating the attribute 'lxd-nftables'
         at /home/slyfox/dev/git/nixpkgs-master/pkgs/os-specific/linux/nftables/default.nix:78:5:
           77|     inherit (nixosTests) firewall-nftables;
           78|     lxd-nftables = nixosTests.lxd.nftables;
             |     ^
           79|     nat = { inherit (nixosTests.nat.nftables) firewall standalone; };

       error: attribute 'lxd' missing
       at /home/slyfox/dev/git/nixpkgs-master/pkgs/os-specific/linux/nftables/default.nix:78:20:
           77|     inherit (nixosTests) firewall-nftables;
           78|     lxd-nftables = nixosTests.lxd.nftables;
             |                    ^
           79|     nat = { inherit (nixosTests.nat.nftables) firewall standalone; };
       Did you mean one of lxc, atd, lxqt, ly or mpd?
```
