From: "ethernet8023" <ethernet8023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.torch: cudnn runtime compilation fails - libnvrtc not in runpath
Date: Wed, 10 Dec 2025 00:37:44 +0000
Message-ID: <461334.c3634867599@nixpkgs.nixlore.dev>
In-Reply-To: <461334@nixpkgs.nixlore.dev>
References: <461334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461334#issuecomment-3634867599
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you re-run your test with LD_DEBUG=libs, and locate the "using DT_RUNPATH from ..." bit relating to the libnvrtc look-up? Ty


I don't see any "using DT_RUNPATH from ..." in my output.

FWIW, this is running under nix-gl-host on ubuntu.
Here's all the logs from the `torch` package: https://gist.github.com/arilotter/0993568341df8df1cc9aa422b6735cfd

What seems to be of note is 
```
   3043400:     calling init: /nix/store/sqdpvh996bxbpg93pjp4zbaw3a8j6lza-cuda12.8-cudnn-9.13.0.50-lib/lib/libcudnn_engines_precompiled.so.9.13.0
   3043400:
   3043400:     python: error: symbol lookup error: undefined symbol: InitializeInjectionCaskEnhanced (fatal)
```


surprisingly though, the torch-bin package does have the same error.
here's the output from the working torch-bin one: https://gist.github.com/arilotter/e10d3224745ebcc6ed8ceb27e7111b4d
