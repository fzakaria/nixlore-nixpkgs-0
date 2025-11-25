From: "emaiax" <emaiax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iterm2: 3.5.14 -> 3.6.6, update script and new maintainer
Date: Tue, 25 Nov 2025 13:48:34 +0000
Message-ID: <457938.c3575749579@nixpkgs.nixlore.dev>
In-Reply-To: <457938@nixpkgs.nixlore.dev>
References: <457938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457938#issuecomment-3575749579
X-GitHub-Login: emaiax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank, thanks for your comment. I've understood the differences and made the correct changes. I've decided to use `nix-fetch-url --unpack`, which does exactly what we need and returns the hash of the contents instead of the URL string.

I also built the package using the command below.
```
❯ nix-build -E 'with import <nixpkgs> {}; callPackage ./pkgs/by-name/it/iterm2/package.nix {}'
This derivation will be built:
  /nix/store/09il4192lmjp1mny7w34c09y4axaw8b4-iterm2-3.6.6.drv
building '/nix/store/09il4192lmjp1mny7w34c09y4axaw8b4-iterm2-3.6.6.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/v5jdb8xmp81d5s3xjvpgngndj4bd4hyi-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
/nix/store/nk30y2nqp9c6a37mnhwclrdfyh5fj579-iterm2-3.6.6

❯ ls -la /nix/store/nk30y2nqp9c6a37mnhwclrdfyh5fj579-iterm2-3.6.6/bin
.r-xr-xr-x root wheel 170 B Wed Dec 31 21:00:01 1969 iterm2
```
Please let me know if there's anything else to fix, and thanks for the code review! 🎯
