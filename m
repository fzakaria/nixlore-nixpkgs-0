From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix regression, propagating too much
Date: Sat, 01 Nov 2025 12:59:42 +0000
Message-ID: <457424.c3476356330@nixpkgs.nixlore.dev>
In-Reply-To: <457424@nixpkgs.nixlore.dev>
References: <457424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457424#issuecomment-3476356330
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ firefox=$(nix build --refresh --no-link -f "<nixpkgs>" -I nixpkgs=flake:github:SomeoneSerge/nixpkgs/fix/cuda13/firefox --arg config '{ cudaSupport = true; allowUnfree = true; }' firefox-unwrapped --print-out-paths)
$ nvcc=$(nix-store --query --requisites "$firefox" | grep nvcc)
$ nix why-depends --precise "$firefox" "$nvcc"
/nix/store/7bhgsk9ck0vpbzyhy0zlvywnl0wzlisv-firefox-unwrapped-144.0.2
└───lib/firefox/libonnxruntime.so: …y9-protobuf-32.1/lib:/nix/store/d5y203f75h6ygm1cr3fbnwh5sn8fa668-cuda12.8-nccl-2.28.7-1/lib:/nix…
    → /nix/store/d5y203f75h6ygm1cr3fbnwh5sn8fa668-cuda12.8-nccl-2.28.7-1
    └───lib/libnccl.so.2.28.7: …-m 64 -l:..&devrt -L /nix/store/a9d5nqjvd81kq3rxpch647xxasvfvvpi-9..l....c_nvcc-..../bin/..//lib…
        → /nix/store/a9d5nqjvd81kq3rxpch647xxasvfvvpi-cuda12.8-cuda_nvcc-12.8.93
