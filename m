From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Wed, 14 Oct 2026 16:48:40 +0000
Message-ID: <573885.rc4273682541@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.a0866fb7777e@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.a0866fb7777e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4273682541
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/composable_kernel/default.nix b/pkgs/development/rocm-modules/composable_kernel/default.nix
> @@ -7,6 +7,16 @@
> [...]
> +    # In ROCm 10 CK's per-op conv instance libraries are OBJECT libraries aggregated
> +    # into a single STATIC target `device_conv_operations`
> +    # (library/src/tensor_operation_instance/gpu/CMakeLists.txt). Under
> +    # MIOPEN_REQ_LIBS_ONLY (our default) that umbrella is the only conv target built
> +    # (device_other/gemm/mha/contraction are gated NOT MIOPEN_REQ_LIBS_ONLY).
> +    conv_ops = {
> +      targets = [
> +        "device_conv_operations"

Separate grouping works with the memory/cpu limit changes starting on line 213. Do you have evidence aggregating under this umbrella will not break builds on other users machines?
