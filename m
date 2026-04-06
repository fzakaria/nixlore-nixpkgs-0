From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: unbreak on darwin
Date: Mon, 06 Apr 2026 18:26:05 +0000
Message-ID: <506652.rc3040978896@nixpkgs.nixlore.dev>
In-Reply-To: <506652.rc3035678529@nixpkgs.nixlore.dev>
References: <506652@nixpkgs.nixlore.dev> <506652.rc3035678529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506652#discussion_r3040978896
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -45,9 +47,11 @@ stdenv.mkDerivation (finalAttrs: {
>      (yarn-berry.yarnBerryConfigHook.override { inherit nodejs; })
>      (python3.withPackages (ps: [ ps.setuptools ])) # Used by node-gyp
>      makeWrapper
> +    patchelf

Yes, it appears on Darwin (x86 and ARM):

```
Running phase: fixupPhase
@nix {"action":"setPhase","phase":"fixupPhase"}
checking for references to /nix/var/nix/builds/nix-92803-3130315814/ in /nix/store/jlqpbvz7sjdsnxfgkm8qj7x298wkbazj-actual-server-26.3.0...
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
patching script interpreter paths in /nix/store/jlqpbvz7sjdsnxfgkm8qj7x298wkbazj-actual-server-26.3.0
stripping (with command strip and flags -S) in  /nix/store/jlqpbvz7sjdsnxfgkm8qj7x298wkbazj-actual-server-26.3.0/lib /nix/store/jlqpbvz7sjdsnxfgkm8qj7x298wkbazj-actual-server-26.3.0/bin
fixupPhase completed in 1 minutes 55 seconds
```

After adding patchelf:

```
Running phase: fixupPhase
@nix {"action":"setPhase","phase":"fixupPhase"}
shrinking RPATHs of ELF executables and libraries in /nix/store/ivq8jqkp6wwngpdcc42fxgh7gjqr391s-actual-server-26.3.0
shrinking /nix/store/ivq8jqkp6wwngpdcc42fxgh7gjqr391s-actual-server-26.3.0/lib/actual/node_modules/bcrypt/prebuilds/linux-arm/bcrypt.glibc.node
shrinking /nix/store/ivq8jqkp6wwngpdcc42fxgh7gjqr391s-actual-server-26.3.0/lib/actual/node_modules/bcrypt/prebuilds/linux-arm/bcrypt.musl.node
shrinking /nix/store/ivq8jqkp6wwngpdcc42fxgh7gjqr391s-actual-server-26.3.0/lib/actual/node_modules/bcrypt/prebuilds/linux-arm64/bcrypt.glibc.node
shrinking /nix/store/ivq8jqkp6wwngpdcc42fxgh7gjqr391s-actual-server-26.3.0/lib/actual/node_modules/bcrypt/prebuilds/linux-arm64/bcrypt.musl.node
shrinking /nix/store/ivq8jqkp6wwngpdcc42fxgh7gjqr391s-actual-server-26.3.0/lib/actual/node_modules/bcrypt/prebuilds/linux-x64/bcrypt.glibc.node
shrinking /nix/store/ivq8jqkp6wwngpdcc42fxgh7gjqr391s-actual-server-26.3.0/lib/actual/node_modules/bcrypt/prebuilds/linux-x64/bcrypt.musl.node
checking for references to /nix/var/nix/builds/nix-64289-404716943/ in /nix/store/ivq8jqkp6wwngpdcc42fxgh7gjqr391s-actual-server-26.3.0...
patching script interpreter paths in /nix/store/ivq8jqkp6wwngpdcc42fxgh7gjqr391s-actual-server-26.3.0
stripping (with command strip and flags -S) in  /nix/store/ivq8jqkp6wwngpdcc42fxgh7gjqr391s-actual-server-26.3.0/lib /nix/store/ivq8jqkp6wwngpdcc42fxgh7gjqr391s-actual-server-26.3.0/bin
fixupPhase completed in 1 minutes 10 seconds
```

(I think `.node` files are WebAssembly)

Interestingly, on Linux it prints `patchelf: wrong ELF type`
https://hydra.nixos.org/build/325053799/nixlog/4
