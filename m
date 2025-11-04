From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix regression, propagating too much
Date: Tue, 04 Nov 2025 23:03:51 +0000
Message-ID: <457424.c3488314028@nixpkgs.nixlore.dev>
In-Reply-To: <457424@nixpkgs.nixlore.dev>
References: <457424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457424#issuecomment-3488314028
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@UlyssesZh I'll try tomorrow

@Janrupf you were so much more on-point than I realized:
```console
$ onnxruntime=$(nix build --refresh --no-link -f "<nixpkgs>" -I nixpkgs=flake:github:SomeoneSerge/nixpkgs/7aebac99c040df73d15198784a6da075e971e4e1 --arg config '{ cudaSupport = true; cudaCapabilities = [ "8.6" "8.9" ]; allowUnfree = true; }' onnxruntime --print-out-paths)
$ echo $onnxruntime
/nix/store/6id3nj2y9knjgsw4qiz3dlsw7gzwa2c7-onnxruntime-1.22.2
$ nix-store --query --requisites "$onnxruntime" | grep nvcc
$ onnxruntime=$(nix build --refresh --no-link -f "<nixpkgs>" -I nixpkgs=flake:github:SomeoneSerge/nixpkgs/7aebac99c040df73d15198784a6da075e971e4e1 --arg config '{ cudaSupport = true; allowUnfree = true; }' onnxruntime --print-out-paths)
$ nvcc=$(nix-store --query --requisites "$onnxruntime" | grep nvcc)
$ nix why-depends --precise "$onnxruntime" "$nvcc"
/nix/store/hmz27nmhys5pm2f86d0c5793234r8d4r-onnxruntime-1.22.2
└───lib/libonnxruntime_providers_cuda.so: …,rt,@.3dev......! -L /nix/store/a9d5nqjvd81kq3rxpch647xxasvfvvpi-9.......c_nvcc-..../bin/..//lib…
    → /nix/store/a9d5nqjvd81kq3rxpch647xxasvfvvpi-cuda12.8-cuda_nvcc-12.8.93
```
I.e. this PR disappears the direct reference otherwise present in `onnxruntime`, but only for `cudaCapabilities = [ "8.6" "8.9" ]`, not for the default larger set
