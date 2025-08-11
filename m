From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: mark broken on darwin
Date: Mon, 11 Aug 2025 03:13:13 +0000
Message-ID: <429713.c3173157481@nixpkgs.nixlore.dev>
In-Reply-To: <429713@nixpkgs.nixlore.dev>
References: <429713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429713#issuecomment-3173157481
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce the failure
```sh
> git log -n 1
commit dc1ffd65b39cb0e27b33106c35b59abb55fe8133 (HEAD)
Author: R. RyanTM <ryantm-bot@ryantm.com>
Date:   Mon Jul 28 21:32:28 2025 +0000

    n8n: 1.103.0 -> 1.104.1

> NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#n8n    

> ./result/bin/n8n --version
1.104.1

> nix-shell -p nix-info --run "nix-info -m"      
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/bbf3y69mpkma10l497hagr3amwh12rgx-source`
```
