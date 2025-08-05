From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: veloren
Date: Tue, 05 Aug 2025 07:27:07 +0000
Message-ID: <431034.c3153830470@nixpkgs.nixlore.dev>
In-Reply-To: <431034@nixpkgs.nixlore.dev>
References: <431034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431034#issuecomment-3153830470
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into it!  I tried building my system with Veloren again, and now I get:
```
❯ nix log /nix/store/hc94jkxx8zc4xl4vkla08l88sil57xnk-system-path.drv

pkgs.buildEnv error: not a directory: `/nix/store/9pqlplzm9vdm34456s26n4gk1g5phg8s-veloren-0.17.0/share/metainfo'
```

`/nix/store/9pqlplzm9vdm34456s26n4gk1g5phg8s-veloren-0.17.0/share/metainfo` is a file, not a directory:
```
❯ ls /nix/store/9pqlplzm9vdm34456s26n4gk1g5phg8s-veloren-0.17.0/share/
 #                                       name                                        type    size       modified
 0   /nix/store/9pqlplzm9vdm34456s26n4gk1g5phg8s-veloren-0.17.0/share/applications   dir       54 B   55 years ago
 1   /nix/store/9pqlplzm9vdm34456s26n4gk1g5phg8s-veloren-0.17.0/share/metainfo       file    3.9 kB   55 years ago
 2   /nix/store/9pqlplzm9vdm34456s26n4gk1g5phg8s-veloren-0.17.0/share/pixmaps        file   28.9 kB   55 years ago
 3   /nix/store/9pqlplzm9vdm34456s26n4gk1g5phg8s-veloren-0.17.0/share/veloren        dir       12 B   55 years ago
```

`nix-shell -p nix-info --run "nix-info -m"`:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20250803.5b09dc4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/4danq4f7rxpsax7bx18709c533v9krii-source`
