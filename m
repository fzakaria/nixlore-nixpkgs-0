From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: 1.30 -> 1.31
Date: Thu, 27 Nov 2025 07:42:47 +0000
Message-ID: <460660.c3584547683@nixpkgs.nixlore.dev>
In-Reply-To: <460660@nixpkgs.nixlore.dev>
References: <460660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460660#issuecomment-3584547683
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x86_64 failure doesn't seem to have anything to do with pahole

(I can't even tell what package failed to build though, ruff?  but kernel at least built until the end, we just didn't get the bpf tests to run...)
```
stripping (with command strip and flags -S -p) in  /nix/store/i2ib1k4xjd636n68lf51g7pg05lnf28h-ruff-0.14.3/bin
  CC [M]  drivers/net/wireless/intel/ipw2x00/ipw2200.o
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 0.14.3 in the output of the command /nix/store/i2ib1k4xjd636n68lf51g7pg05lnf28h-ru
ff-0.14.3/bin/ruff --version
ruff 0.14.3
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
error: 1 dependencies of derivation '/nix/store/h8zqrwk5ngwg5aqgkl58qpqwh8x6lzd4-nixos-test-driver-1.1.drv' failed to build
```

staging is always a pain to test, and the default kernel config is way too big for me/I still haven't figured out how to override the config with a minimal one, so unless someone knows how to get tests to re-run I'd say we probably can merge this and hope for the best...?
