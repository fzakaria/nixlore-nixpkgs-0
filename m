From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cuda-modules: surface capability-category helpers into _cuda.db and _cuda.lib
Date: Tue, 27 Oct 2026 03:43:19 +0000
Message-ID: <532065.r5661943170@nixpkgs.nixlore.dev>
In-Reply-To: <532065@nixpkgs.nixlore.dev>
References: <532065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532065#pullrequestreview-5661943170
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if you rebase you can do something like this to invent and simplify jetson support

```diff
-  hasJetsonCudaCapability = lib.any (
-    cudaCapability: _cuda.db.cudaCapabilityToInfo.${cudaCapability}.isJetson or false
-  ) (config.cudaCapabilities or [ ]);
+  hasJetsonCudaCapability = _cuda.lib._cudaCapabilitiesIncludeJetson (config.cudaCapabilities or [ ]);
```

## on master

```bash
$ git grep -n 'isJetson or false' -- pkgs/top-level/cuda-packages.nix
pkgs/top-level/cuda-packages.nix:17:    cudaCapability: _cuda.db.cudaCapabilityToInfo.${cudaCapability}.isJetson or false

$ nix-instantiate --eval --strict --expr 'map (import ./pkgs/development/cuda-modules/_cuda).lib._cudaCapabilitiesIncludeJetson [ [ "8.7" ] [ "8.9" ] ]'
error:
       … while calling the 'map' builtin
         at «string»:1:1:
            1| map (import ./pkgs/development/cuda-modules/_cuda).lib._cudaCapabilitiesIncludeJetson [ [ "8.7" ] [ "8.9" ] ]
             | ^

       … while evaluating the first argument passed to builtins.map

       … while evaluating the attribute 'lib._cudaCapabilitiesIncludeJetson'
         at /home/reap/Desktop/nixpkgs/pkgs/development/cuda-modules/_cuda/default.nix:25:3:
           24|   manifests = import ./manifests { inherit lib; };
           25|   lib = import ./lib {
             |   ^
           26|     _cuda = final;

       error: attribute '_cudaCapabilitiesIncludeJetson' missing
       at «string»:1:5:
            1| map (import ./pkgs/development/cuda-modules/_cuda).lib._cudaCapabilitiesIncludeJetson [ [ "8.7" ] [ "8.9" ] ]
             |     ^

$ git grep -l -w -e _cudaCapabilitiesIncludeJetsonArch -e getJetsonCudaCapabilitiesForArch -e cudaArchNameToJetsonCapabilities -- '*.nix'
```

## on this branch

```bash
$ git grep -n 'isJetson or false' -- pkgs/top-level/cuda-packages.nix

$ nix-instantiate --eval --strict --expr 'map (import ./pkgs/development/cuda-modules/_cuda).lib._cudaCapabilitiesIncludeJetson [ [ "8.7" ] [ "8.9" ] ]'
[ true false ]

$ git grep -l -w -e _cudaCapabilitiesIncludeJetsonArch -e getJetsonCudaCapabilitiesForArch -e cudaArchNameToJetsonCapabilities -- '*.nix'
pkgs/development/cuda-modules/_cuda/db/default.nix
pkgs/development/cuda-modules/_cuda/lib/cuda.nix
pkgs/development/cuda-modules/_cuda/lib/default.nix
```
