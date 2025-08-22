From: "mccurdyc" <mccurdyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] envoy: switch default WASM runtime to wasmtime
Date: Fri, 22 Aug 2025 02:35:42 +0000
Message-ID: <435633.c3212833722@nixpkgs.nixlore.dev>
In-Reply-To: <435633@nixpkgs.nixlore.dev>
References: <435633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435633#issuecomment-3212833722
X-GitHub-Login: mccurdyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```shell
> # checked out your branch https://github.com/lukegb/nixpkgs/tree/envoy
> [mccurdyc@nuc] [by-name/en/envoy] [HEAD(f89b85d)]                                                                
> 22:12:09 %% nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {wasmRuntime="wasmtime";}' 
> ```
>
> 🤞 letting this run tonight.

@lukegb cool so now I just need an overlay to set the depsHash like you said. But for now I'll just set it in my `nix-build` command and try running again 🤞
```bash
error: hash mismatch in fixed-output derivation '/nix/store/d20vi0fsg8xs1lsj45n9276prrysvl1s-envoy-1.35.1-deps.tar.gz.drv':                                                                                                       
         specified: sha256-t4Xv4UGYW5YU0kmv+1rdf2JvM1BYQyNWdtpz6Cdmxm4=                                          
            got:    sha256-fY9YZ9XHHgTednLno1+6HbuAwgtIKDcw5l/nxAXgt8Q=                                          
error: 1 dependencies of derivation '/nix/store/a3zlprs0q94zrr31zpiqcyvma8z30gnk-envoy-1.35.1.drv' failed to build   
```
```bash
%% uname -a                                                                                             
Linux nuc 6.12.39 #1-NixOS SMP PREEMPT_DYNAMIC Thu Jul 17 16:37:24 UTC 2025 x86_64 GNU/Linux  
```
```bash
nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {wasmRuntime="wasmtime"; depsHash="sha256-fY9YZ9XHHgTednLno1+6HbuAwgtIKDcw5l/nxAXgt8Q="; }'
```
