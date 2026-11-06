From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk: pkgsi686Linux.openjdk is impossible to build without cache
Date: Fri, 06 Nov 2026 13:12:55 +0000
Message-ID: <583680.c6685636877@nixpkgs.nixlore.dev>
In-Reply-To: <583680@nixpkgs.nixlore.dev>
References: <583680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583680#issuecomment-6685636877
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's not how `nativeBuildInputs` work. even if it's not all downloaded/realised, you still need to evaluate the entire chain of dependencies going into your program.

if we look at https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/desktops/pipewire/pipewire.nix, we see that the only 32-bit stuff it grabs is `pkgsi686Linux.pipewire`. on latest nixpkgs master, this builds just fine:
```console
$ nix-build -A pkgsi686Linux.pipewire
/nix/store/sn4imz99b79179bc0pydgw9q433if9zr-pipewire-1.6.9
```

if we trace through the code, we can trace this back to these lines right here:
https://github.com/NixOS/nixpkgs/blob/b88bbad379524f67d9aa8ef128ee726e286484e9/pkgs/by-name/ru/rubberband/package.nix#L41-L43

so `rubberband` pulls in `jdk_headless` *unless* it's x86_32. so… what are your platform specifications such that it's *not* `x86_32` but it is part of `pkgsi686Linux`? that seems… odd, if your host machine is a regular x86_64-linux machine.

(in practice, my *guess* is that it'd probably be more Correct for `rubberband` to check for whether the jdk is `lib.meta.availableOn` the `hostPlatform`, and then conditionally enable `jdk_headless`/JNI support there, but that still doesn't explain why you've ended up in wack platform conditions)
