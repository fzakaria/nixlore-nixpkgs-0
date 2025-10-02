From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: 0.10.1.1 -> 0.10.2
Date: Thu, 02 Oct 2025 22:48:48 +0000
Message-ID: <447722.c3363493452@nixpkgs.nixlore.dev>
In-Reply-To: <447722@nixpkgs.nixlore.dev>
References: <447722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447722#issuecomment-3363493452
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How was it building on this branch earlier today???

This builds the working Python 3.12 CPU version:
```console
[daniel@laptop:~/Source/nixpkgs]$ nix-build -I nixpkgs=https://github.com/daniel-fahey/nixpkgs/archive/fbc1629b8775a9eeb932f1b79d14fa973adb67ec.tar.gz   --expr 'with import <nixpkgs> { }; python312Packages.vllm'
/nix/store/zdm5svz7ygij3dj13djsizm1zggbnapw-python3.12-vllm-0.10.2
```
And this is the broken one:
```console
[daniel@laptop:~/Source/nixpkgs]$ nix-build -I nixpkgs=https://github.com/daniel-fahey/nixpkgs/archive/e7fb8960241ab2211c471004bcd2b04683767c33.tar.gz   --expr 'with import <nixpkgs> { }; python312Packages.vllm'
this derivation will be built:
  /nix/store/j98dgdx87kjahfj73cd0wvzp3c0px4dh-python3.12-vllm-0.10.2.drv
building '/nix/store/j98dgdx87kjahfj73cd0wvzp3c0px4dh-python3.12-vllm-0.10.2.drv' on 'ssh://eu.nixbuild.net'...
copying 0 paths...
[nixbuild.net] Cached build failure. The id of the previously failed build is 4565380. See this link for the failed build details and logs: https://nixbuild.net/builds/4565380?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxD5BSINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYg9eyp0wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEITTlgISJAgAEiAGRu1AM51kzPYGl4nShP2nj4SwLZdIQEZhBaIO6KS15xpATQzlvJ7Y-SLutaWbRFkbSrm3qOrarrHr60v_1kS5vx08FGnOtkZSZjwNvMDFTJwiO1O-MfmWac0BNAXtrNz8ASIiCiAuWrCOa6uQpEanWP7s1LJ8iKWZhtugtJoeboULO7JD1w==
[nixbuild.net] To turn off build failure caching, see https://docs.nixbuild.net/settings/#reuse-build-failures
error: build of '/nix/store/j98dgdx87kjahfj73cd0wvzp3c0px4dh-python3.12-vllm-0.10.2.drv' on 'ssh://eu.nixbuild.net' failed: Cached build failure (build 4565380): Cannot build '/nix/store/j98dgdx87kjahfj73cd0wvzp3c0px4dh-python3.12-vllm-0.10.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/cfj51613p4smfza7150mzsk21smfrzxl-python3.12-vllm-0.10.2
         /nix/store/l2gjwc39xss9hg63rbpgh66is87ay4iw-python3.12-vllm-0.10.2-dist
error: Cannot build '/nix/store/j98dgdx87kjahfj73cd0wvzp3c0px4dh-python3.12-vllm-0.10.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/cfj51613p4smfza7150mzsk21smfrzxl-python3.12-vllm-0.10.2
         /nix/store/l2gjwc39xss9hg63rbpgh66is87ay4iw-python3.12-vllm-0.10.2-dist
       Last 2 log lines:
       > [nixbuild.net] Cached build failure. The id of the previously failed build is 4565380. See this link for the failed build details and logs: https://nixbuild.net/builds/4565380?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxD5BSINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYg9eyp0wYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEITTlgISJAgAEiAGRu1AM51kzPYGl4nShP2nj4SwLZdIQEZhBaIO6KS15xpATQzlvJ7Y-SLutaWbRFkbSrm3qOrarrHr60v_1kS5vx08FGnOtkZSZjwNvMDFTJwiO1O-MfmWac0BNAXtrNz8ASIiCiAuWrCOa6uQpEanWP7s1LJ8iKWZhtugtJoeboULO7JD1w==
       > [nixbuild.net] To turn off build failure caching, see https://docs.nixbuild.net/settings/#reuse-build-failures
       For full logs, run:
         nix log /nix/store/j98dgdx87kjahfj73cd0wvzp3c0px4dh-python3.12-vllm-0.10.2.drv
```
Comparing the build inputs:
```console
[daniel@laptop:~/Source/nixpkgs]$ diff \
> <(nix derivation show --impure -I nixpkgs=https://github.com/daniel-fahey/nixpkgs/archive/fbc1629b8775a9eeb932f1b79d14fa973adb67ec.tar.gz --expr 'with import <nixpkgs> { }; python312Packages.vllm' | jq -r '.[] | .inputDrvs | keys[]') \
> <(nix derivation show --impure -I nixpkgs=https://github.com/daniel-fahey/nixpkgs/archive/e7fb8960241ab2211c471004bcd2b04683767c33.tar.gz --expr 'with import <nixpkgs> { }; python312Packages.vllm' | jq -r '.[] | .inputDrvs | keys[]')
57a58
> /nix/store/lnybvwfry02293c564dm33kv7ash7bck-python3.12-blake3-1.0.7.drv
71d71
< /nix/store/rc213bx4f77s732gj49y51r87z5mcjzy-python3.12-blake3-1.0.6.drv
```
Blake3-py was updated in 29c1e9e8b18198c2d7a4cb6db92758f7b08e66b8, maybe somehow relevant? It _is_ a dependency.
