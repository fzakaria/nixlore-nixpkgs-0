From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix regression, propagating too much
Date: Sat, 01 Nov 2025 03:28:16 +0000
Message-ID: <457424.c3475659895@nixpkgs.nixlore.dev>
In-Reply-To: <457424@nixpkgs.nixlore.dev>
References: <457424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457424#issuecomment-3475659895
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok now thats weird:

```
❯ nix why-depends --all --precise /nix/store/9bwh9xx4y08fw2384jkz3s3ai3fzg0np-onnxruntime-1.22.2 /nix/store/ygd3s9zm1pf77n3q3ac63v58www5scbc-cuda12.8-cuda_nvcc-12.8.93
/nix/store/9bwh9xx4y08fw2384jkz3s3ai3fzg0np-onnxruntime-1.22.2
├───lib/libonnxruntime_providers_cuda.so: …,rt,@.3dev......! -L /nix/store/ygd3s9zm1pf77n3q3ac63v58www5scbc-9.......c_nvcc-..../bin/..//lib…
│   → /nix/store/ygd3s9zm1pf77n3q3ac63v58www5scbc-cuda12.8-cuda_nvcc-12.8.93
├───lib/libonnxruntime_providers_cuda.so: …nn-9.13.0.50-lib/lib:/nix/store/80x699lyc99dahf85iqdv6z1f0vv6vz2-cuda12.8-cuda_cudart-12.8.90/li…
│   → /nix/store/80x699lyc99dahf85iqdv6z1f0vv6vz2-cuda12.8-cuda_cudart-12.8.90
│   └───nix-support/propagated-build-inputs: …fhjm-setup-cuda-hook /nix/store/ygd3s9zm1pf77n3q3ac63v58www5scbc-cuda12.8-cuda_nvcc-12.8.93 /nix…
│       → /nix/store/ygd3s9zm1pf77n3q3ac63v58www5scbc-cuda12.8-cuda_nvcc-12.8.93
└───lib/libonnxruntime.so.1.22.2: …y9-protobuf-32.1/lib:/nix/store/j55nsg143a22krndzhnr9f8ji78vlrdw-cuda12.8-nccl-2.27.6-1/lib:/nix…
    → /nix/store/j55nsg143a22krndzhnr9f8ji78vlrdw-cuda12.8-nccl-2.27.6-1
    └───lib/libnccl.so.2.27.6: …-m 64 -l:..&devrt -L /nix/store/ygd3s9zm1pf77n3q3ac63v58www5scbc-9..l....c_nvcc-..../bin/..//lib…
        → /nix/store/ygd3s9zm1pf77n3q3ac63v58www5scbc-cuda12.8-cuda_nvcc-12.8.93
```

Screenshot because of colors: ![screenshot of the terminal](https://img.janrupf.net/i/yetvh.png).

Just figured out `--precise` exists. To be clear, this is pre your PR, but I don't understand the behavior of the compiler here
