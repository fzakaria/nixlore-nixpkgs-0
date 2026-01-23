From: "fomichevmi" <fomichevmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourceHighlight: use stable repo for patches
Date: Fri, 23 Jan 2026 12:36:56 +0000
Message-ID: <483034.c3790048647@nixpkgs.nixlore.dev>
In-Reply-To: <483034@nixpkgs.nixlore.dev>
References: <483034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483034#issuecomment-3790048647
X-GitHub-Login: fomichevmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cannot reproduce
>
> ```
>  ➜ nix-build -A sourceHighlight.patches --check
> copying path '/nix/store/5aynn0c4ghdkyj8r8rrlhnjln0y642rq-patchutils-0.3.3' from 'https://cache.nixos.org'
> resolved derivation: '/nix/store/z0pggk7k5rdq8nxrbsp6gifvy0in26h7-?id=904949c9026cb772dc93fbe0947a252ef47127f4.drv' -> '/nix/store/96a8pqpzsa750l8mp0p3zncxg33mc2x5-?id=904949c9026cb772dc93fbe0947a252ef47127f4.drv'
> resolved derivation: '/nix/store/vdf5nc2v9plxhf0yisdlx3ila498y48m-gcc-12.patch.drv' -> '/nix/store/iznkr7gznpgs46gywd3m1x61kz9gbhh2-gcc-12.patch.drv'
> ?id=904949c9026cb772dc93fbe0947a252ef47127f> checking outputs of '/nix/store/96a8pqpzsa750l8mp0p3zncxg33mc2x5-?id=904949c9026cb772dc93fbe0947a252ef47127f4.drv'
> gcc-12.patch> checking outputs of '/nix/store/iznkr7gznpgs46gywd3m1x61kz9gbhh2-gcc-12.patch.drv'
> ?id=904949c9026cb772dc93fbe0947a252ef47127f> structuredAttrs is enabled
> gcc-12.patch> structuredAttrs is enabled
> ?id=904949c9026cb772dc93fbe0947a252ef47127f>
> ?id=904949c9026cb772dc93fbe0947a252ef47127f> trying https://git.savannah.gnu.org/cgit/src-highlite.git/patch/?id=904949c9026cb772dc93fbe0947a252ef47127f4
> ?id=904949c9026cb772dc93fbe0947a252ef47127f>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
> ?id=904949c9026cb772dc93fbe0947a252ef47127f>                                  Dload  Upload   Total   Spent    Left  Speed
> gcc-12.patch>
> gcc-12.patch> trying https://git.savannah.gnu.org/cgit/src-highlite.git/patch/?id=ab9fe5cb9b85c5afab94f2a7f4b6d7d473c14ee9
> gcc-12.patch>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
> gcc-12.patch>                                  Dload  Upload   Total   Spent    Left  Speed
> gcc-12.patch> 100   154 100   154   0     0   153     0   0:00:01  0:00:01 --:--:--   153
> ?id=904949c9026cb772dc93fbe0947a252ef47127f> 100   154 100   154   0     0   147     0   0:00:01  0:00:01 --:--:--   147
> ?id=904949c9026cb772dc93fbe0947a252ef47127f> 100  1678   0  1678   0     0  1136     0  --:--:--  0:00:01 --:--:-- 25815
> gcc-12.patch> 100  3023   0  3023   0     0  1717     0  --:--:--  0:00:01 --:--:--  7851
> /nix/store/9alq92lf7ixh8s6fsm8x19djxwjdygr2-?id=904949c9026cb772dc93fbe0947a252ef47127f4
> /nix/store/9krhmi6kxjdn021jg3fkl3c7hpayn51f-gcc-12.patch
> ```
For me it fails. Try with
```
nix-store --realise --check <your built derivation>
```
Also, i run it under nix 2.31 if it matters
