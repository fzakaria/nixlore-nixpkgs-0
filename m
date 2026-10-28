From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus-prime: fixes for emulation under Rosetta2
Date: Wed, 28 Oct 2026 00:39:35 +0000
Message-ID: <576729.rc4395760060@nixpkgs.nixlore.dev>
In-Reply-To: <576729.rc4371449699@nixpkgs.nixlore.dev>
References: <576729@nixpkgs.nixlore.dev> <576729.rc4371449699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576729#discussion_r4395760060
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
> @@ -110,6 +112,11 @@ stdenv.mkDerivation (finalAttrs: {
>      fi
>      set -e
>  
> +    # vendored library contains undocumented x87 instruction FFREEP
> +    # that rosetta-linux does not support; patch it out with the

There are very few official docs from Apple about Rosetta Linux (they basically just cover how to expose the virtiofs share containing Rosetta to the guest VM).
This [writeup](https://github.com/lambadalambda/quartus-mister/blob/main/README.md) from the MiSTer folks discusses the `FFREEP` issue in more detail.

As I was trying to create a minimal reproduction of this issue, I actually discovered that the problem is no longer present on macOS 27:
```c
int main(void) {
    __asm__ volatile(
        "ffreep %%st(0)"
        ::: "st");
}
```
```
zig cc -target x86_64-linux-musl test.c
/run/rosetta/rosetta a.out
```
I am currently trying to get my hands on a macOS 26 device to confirm that this was fixed sometime between macOS 27 and 26, because I definitely ran into this issue just a few months ago on several macOS 26 devices.
If this issue has truly been fixed in Rosetta2, I will drop this patch from this PR (even though things will still break on older macOS releases) because the maintainers were historically not very enthused about including this change.
