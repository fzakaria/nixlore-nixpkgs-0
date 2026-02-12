From: "cryptk" <cryptk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocm-runtime: backport CWSR/stack kernel discovery patch
Date: Thu, 12 Feb 2026 20:10:47 +0000
Message-ID: <489098.c3893145600@nixpkgs.nixlore.dev>
In-Reply-To: <489098@nixpkgs.nixlore.dev>
References: <489098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489098#issuecomment-3893145600
X-GitHub-Login: cryptk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up with something like this:
```
    nixpkgs.overlays = [
      (
        final: prev:
        let
          rocmScope = prev.rocmPackages.overrideScope (
            _final: _prev: {
              clr = _prev.clr.override {
                localGpuTargets = [
                  "gfx1151"
                  "gfx908"
                ];
              };
            }
          );
        in
        {
          rocmPackages = rocmScope;
        }
      )
    ];
```

Had to pull in a gfx9 target otherwise composable_kernels refused to build and I couldn't complete the build.

That said, my testing has been VERY positive with these patches. I have had ComfyUI running basically non-stop without any issues.  I have had Frigate generating AI descriptions of clips using qwen3-vl:8b.

I have had Ollama stop responding once or twice, but I think that is for unrelated reasons. It seems to happen when I'm hitting the GPU pretty hard with ComfyUI and Frigate has multiple requests for image descriptions queued up, and possibly something times out. I get this in my dmesg when it happens:
```
amdgpu 0000:f4:00.0: amdgpu: VM memory stats for proc ollama(319427) task ollama(319421) is non-zero when fini
```

But I am able to just `ollama stop` and `ollama run` to get things going again, which I was never able to before.

All in all, I'm running ROCm from nixpkgs-unstable, but with these two patches added in, and it has been a night and day difference in stability!
