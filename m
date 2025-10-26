From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: add ROCm support
Date: Sun, 26 Oct 2025 04:28:18 +0000
Message-ID: <454399.rc2463190260@nixpkgs.nixlore.dev>
In-Reply-To: <454399.rc2463168444@nixpkgs.nixlore.dev>
References: <454399@nixpkgs.nixlore.dev> <454399.rc2463168444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454399#discussion_r2463190260
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
> @@ -283,6 +283,11 @@ let
>      else
>        "cairo-gtk3${lib.optionalString waylandSupport "-wayland"}";
>  
> +  onnxruntime' = onnxruntime.override {
> +    # Disable ROCm GPU support for onnxruntime in firefox due to security concerns

I don't feel very comfy being responsible for these packages as a dep of a browser given the attack surface. It feels like a much higher quality bar than most packages. We treat updating browsers quickly as a requirement for them to stay around, but don't really have anything about deps of them.

I often find undefined behavior when doing simple testing of my GPU workloads and not particularly trying to break anything or fuzzing. On top of that upstream don't seem to care much about keeping vendored deps up to date. Incomplete examples:

- https://github.com/ROCm/rccl/issues/1469
- https://github.com/ROCm/clr/issues/118
- https://github.com/ROCm/ROCR-Runtime/issues/272
- https://github.com/ROCm/ROCR-Runtime/issues/271
- https://github.com/ROCm/rccl/issues/1469
- https://github.com/ROCm/llvm-project/issues/182
- https://github.com/ROCm/rocm-systems/issues/1069

Is there a mitigating factor involved in how onnxruntime is used by firefox, such as it always being sandboxed away from anything running JS in a separate locked down process?
