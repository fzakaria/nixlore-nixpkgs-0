From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10_29_2: mark insecure
Date: Thu, 02 Jul 2026 18:09:27 +0000
Message-ID: <535889.c4869144667@nixpkgs.nixlore.dev>
In-Reply-To: <535889@nixpkgs.nixlore.dev>
References: <535889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535889#issuecomment-4869144667
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the same time as this package was marked insecure, some lsp servers started depending on it too:
nix-tree output before update:
```console
rs8pq0b8lxk64gpz5hh8cpkv942zb2wx-pnpm-10.34.0                                                                                                                                                                                                                                                     
NAR Size: 16.53 MiB | Closure Size: 240.82 MiB | Added Size: 16.53 MiB                                                                                                                                                                                                                            
Signatures: cache.nixos.org-1                                                                                                                                                                                                                                                                     
Immediate Parents (2): session-desktop-1.18.0, libsession-util-nodejs-0.6.17   
```

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.36, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/kfs4nfy1705ksbn0gv15ls921cc90h2z-source`

nix-tree output on output derivation built with updated flake inputs (refuses to evaluate without
```nix
        nixpkgs.config.permittedInsecurePackages = [
          "pnpm-10.34.0"
        ];
```
):


```console
q2633ak8j9apznwmwhb530zjq2xv69k1-pnpm-10.34.4.drv                                                                                                                                                                                                                                                 
NAR Size: 2.72 KiB | Closure Size: 3.58 MiB | Added Size: 6.25 KiB                                                                                                                                                                                                                                
Signatures: ✗                                                                                                                                                                                                                                                                                     
Immediate Parents (6): tailwindcss-language-server-0.14.29.drv, bash-language-server-5.6.0.drv, bash-language-server-pnpm-deps.drv, svelte-language-server-pnpm-deps.drv, tailwindcss-language-server-pnpm-deps.drv, svelte-language-server-0.18.0.drv (session-desktop gone because broken now)
```
