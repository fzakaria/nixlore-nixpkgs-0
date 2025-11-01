From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix regression, propagating too much
Date: Sat, 01 Nov 2025 04:10:17 +0000
Message-ID: <457424.c3475736738@nixpkgs.nixlore.dev>
In-Reply-To: <457424@nixpkgs.nixlore.dev>
References: <457424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457424#issuecomment-3475736738
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ onnxruntime=$(nix build --refresh --no-link -f "<nixpkgs>" -I nixpkgs=flake:github:SomeoneSerge/nixpkgs/fix/cuda13/firefox-x --arg config '{ cudaSupport = true; cudaCapabilities = [ "8.6" "8.9" ]; allowUnfree = true; }' onnxruntime --print-out-paths)
$ nix-store --query --requisites "$onnxruntime" | grep nvcc
```
EDIT: Running a firefox build to make sure I'm not hallucinating
