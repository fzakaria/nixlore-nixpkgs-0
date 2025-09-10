From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flashinfer: 0.2.14 -> 0.3.1
Date: Wed, 10 Sep 2025 13:51:10 +0000
Message-ID: <438056.c3275077037@nixpkgs.nixlore.dev>
In-Reply-To: <438056@nixpkgs.nixlore.dev>
References: <438056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438056#issuecomment-3275077037
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Oh, actually, I meant that `vllm` was still failing with CUDA support. When running `nix-build --arg config '{ allowUnfree = true; cudaSupport = true;}' -A python312Packages.vllm` on the latest `master`, I get several errors, among which:
> > ```
> > /nix/store/iwq5b12zsm0mzcjh8f7gvggnk7yl70kx-vllm-flash-attn-2.7.4.post1/hopper/epilogue_fwd.hpp(100): error: no instance of function template "cutlass::epilogue::collective::detail::sm90_get_smem_store_op_for_accumulator" matches the argument list
> > ```
>
> Hi, I've been packaging VLLM and ran into this as well. Try this patch on `vllm-flash-attn'`:
>
> ```diff
> diff --git a/hopper/epilogue_fwd.hpp b/hopper/epilogue_fwd.hpp
> index 9725999..7127552 100644
> --- a/hopper/epilogue_fwd.hpp
> +++ b/hopper/epilogue_fwd.hpp
> @@ -93,11 +93,12 @@ struct CollectiveEpilogueFwd {
>      // ((qhead_per_khead, seqlen_q), nheads_kv, batch, num_splits)
>      using ShapeLSEPacked = std::conditional_t<!PackGQA, cute::Shape<int32_t, int32_t, int32_t, int32_t>, cute::Shape<cute::Shape<int32_t, int32_t>, int32_t, int32_t, int32_t>>;
>      using StrideLSEPacked = std::conditional_t<!PackGQA, StrideLSE, cute::Stride<cute::Stride<int64_t, _1>, int64_t, int64_t, int64_t>>;
> +    using EpilogueTile_MN = decltype(select<0, 1>(TileShape_MNK_PV{}));
> 
>      using CopyOpR2S = std::conditional_t<
>          ArchTag::kMinComputeCapability >= 90,
>          // cute::SM90_U32x4_STSM_N if Element size is 2 bytes (fp16, bf16)
> -        decltype(cutlass::epilogue::collective::detail::sm90_get_smem_store_op_for_accumulator<StrideO, Element>()),
> +        decltype(cutlass::epilogue::collective::detail::sm90_get_smem_store_op_for_accumulator<StrideO, Element, EpilogueTile_MN>()),
>          AutoVectorizingCopyWithAssumedAlignment<128>
>      >;
>      using SmemCopyAtomO = Copy_Atom<CopyOpR2S, Element>;
> ```
>
> See: [Dao-AILab/flash-attention#1719](https://github.com/Dao-AILab/flash-attention/pull/1719)

Thanks @poly2it!!!
