From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flashinfer: 0.2.14 -> 0.3.1
Date: Tue, 09 Sep 2025 19:12:34 +0000
Message-ID: <438056.c3271965144@nixpkgs.nixlore.dev>
In-Reply-To: <438056@nixpkgs.nixlore.dev>
References: <438056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438056#issuecomment-3271965144
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, actually, I meant that `vllm` was still failing with CUDA support.
When running `nix-build --arg config '{ allowUnfree = true; cudaSupport = true;}' -A python312Packages.vllm` on the latest `master`, I get several errors, among which:
```
/nix/store/iwq5b12zsm0mzcjh8f7gvggnk7yl70kx-vllm-flash-attn-2.7.4.post1/hopper/epilogue_fwd.hpp(100): error: no instance of function template "cutlass::epilogue::collective::detail::sm90_get_smem_store_op_for_accumulator" matches the argument list
