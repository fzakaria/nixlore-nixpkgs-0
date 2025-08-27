From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] linux_hardened: only provide latest LTS and latest stable version
Date: Wed, 27 Aug 2025 07:18:09 +0000
Message-ID: <432561.c3227063864@nixpkgs.nixlore.dev>
In-Reply-To: <432561@nixpkgs.nixlore.dev>
References: <432561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432561#issuecomment-3227063864
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that fd3c91597555f25b508b6d0f1b37db04b56eac48 broke the eval if `isLTS` attribute in some kernels as:

```
$ nix eval --impure --expr 'with import ./. {}; linuxKernel.kernels.linux_testing.isLTS'
error:
       … while evaluating the attribute 'kernels.linux_testing.isLTS'
         at pkgs/os-specific/linux/kernel/generic.nix:336:15:
          335|               extraMakeFlags
          336|               isLTS
             |               ^
          337|               isZen

       error: attribute 'lts' missing
       at pkgs/os-specific/linux/kernel/mainline.nix:35:15:
           34|       inherit src version;
           35|       isLTS = thisKernel.lts;
             |               ^
           36|
```

Should `isLTS` be conditionally enabled based on presence of `.lts`? Or should it be `isLTS = thisKernel.lts or false;`?
