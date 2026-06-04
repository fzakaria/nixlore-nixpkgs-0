From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/stdenv/linux: init native LLVM
Date: Thu, 04 Jun 2026 21:08:11 +0000
Message-ID: <463395.c4626114683@nixpkgs.nixlore.dev>
In-Reply-To: <463395@nixpkgs.nixlore.dev>
References: <463395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463395#issuecomment-4626114683
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the delay, I just got around to disabling libpfm. @LordGrimmauld does that fix it for you?

I've checked out f0c1c1f8e038b283d5d1f322b90e3837f9827744, put the following into `test.nix`:

```nix
import ./. {
  crossSystem = {
    system = "x86_64-linux";
    useLLVM = true;
  };
  localSystem = {
    system = "x86_64-linux";
    useLLVM = true;
  };
}
```

and tried to build `hello`:

```
$ nix-build test.nix -j 1 -A hello
these 3 derivations will be built:
  /nix/store/9xxln6bindjvvg2msw2qd1c3hscp2srq-stdenv-linux.drv
  /nix/store/p49h57lvr7fjpq7n4as0ix3msyd9wvjm-version-check-hook.drv
  /nix/store/pi77gsh62gh0ifs92a7mbfblp3x53m65-hello-2.12.2.drv
building '/nix/store/9xxln6bindjvvg2msw2qd1c3hscp2srq-stdenv-linux.drv'...
note: keeping build directory "/nix/var/nix/builds/nix-1071440-3742710133/build"
error: output '/nix/store/fsji941p61pnzb3li5vmp86hg0zzaxr5-stdenv-linux' is not allowed to refer to the following paths:
         /nix/store/hf2pf34f4nx7qhhgb7qd9mar31s5d1hx-compiler-rt-libc-21.1.2
         /nix/store/w6k5a0b9qd0bknxbyk0r0390pyri94r3-compiler-rt-libc-21.1.2-dev
building '/nix/store/p49h57lvr7fjpq7n4as0ix3msyd9wvjm-version-check-hook.drv'...
error: Cannot build '/nix/store/pi77gsh62gh0ifs92a7mbfblp3x53m65-hello-2.12.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/a6xn9ldqxx0sxzz4ivgp9nfwb26p06rf-hello-2.12.2
```


(Only 3 derivations in the chain, because the rest got successfully built on previous invocations)
