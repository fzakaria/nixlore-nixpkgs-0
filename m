From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [idea] cross compile equivalence
Date: Sat, 02 May 2026 01:18:59 +0000
Message-ID: <515695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515695
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Motivation

I wanted to run NixOS on a very compute poor ARM device. My desktop PC is about an order of magnitude faster, so it obviously makes sense for me to cross compile to that device. I can quite easily do this by setting:

```nix
  nixpkgs.buildPlatform = builtins.currentSystem; # x86_64-linux
  nixpkgs.hostPlatform = "aarch64-linux";
```

This works, but there is one problem: now my desktop PC is _required_ to rebuild the system config for that ARM device. Even if I just made a small configuration change, I'd need to go to my PC to rebuild. Because if I do it on the device, it would rebuild the world - because the compiler has changed - and that will take forever.

# Analysis

The problem is quite simple. cross-compiling to ARM uses a x86_64-linux -> arm cross compile stdenv, native compiling uses a native arm stdenv. Since the build inputs are different, there are two different sets of derivations that can't replace each other.

But that is rather dumb, because in theory cross-compiling should reproduce the exactly same binary as native compiling. If they do not that would arguably be a compiler bug. The obstacle is that nix cannot see this equivalence. 

# The proposal

It would be really nice if we can just tell nix, that this and this compilers are equivalent, therefore interchangeable as build inputs. Obviously that's not how nix works. So my idea is add another level of cc wrapper, that does:

```bash

# this is /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-aarch64-gcc/bin/gcc

arch="$(uname -m)"

case "$arch" in
    x86_64)
        echo "Running GCC for x86_64 host"
        /nix/store/path-to-aarch64-gcc-for-x86_64-host/bin/gcc main.c -o main
        ;;
    aarch64)
        echo "Running native GCC for ARM64"
        /nix/store/path-to-native-aarch64-gcc/bin/gcc main.c -o main
        ;;
    # ... more cases
esac
```

Which makes it host architecture agnostic, i.e. it runs on whatever architecture, and produces arm64 binaries. Then we would unify "pkgsCross" and normal "pkgs" since our theory is that they should be the same.

(**Edit**: I didn't quite think this through. This approach requires host agnostic wrappers not just for compilers, but for all `nativeBuildInputs`.)

# Disadvantage

The host agnostic wrapper will reference gcc that runs on each of the hosts nixos supports. The closure size will probably be huge.

# Alternatives

1. Use binfmt+qemu instead of cross-compiling on the x86_64 host. This way I can build an arm system configuration on the beefy PC and the result will be reusable on the arm device. But qemu has a pretty big overhead, which means wasted performance.
2. Use binfmt+qemu, and use cross-compiling toolchain on the ARM device. I think this means running x86_64 version of all the tools nixpkgs uses to generate config files etc. which kind of sounds mad but like I said if I was just making minor config changes, this may be tolerable. But I'd need to pull x86_64 derivations onto the ARM device - which has very limited storage - for no good reason. And rebuild will still be pretty slow.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/515695
