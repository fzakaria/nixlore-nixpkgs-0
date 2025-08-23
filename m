From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Sat, 23 Aug 2025 23:30:28 +0000
Message-ID: <427944.c3217475669@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3217475669
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @LunNova The following patches are needed for ISA compatibility, in the following order:
> 
>     * [GZGavinZhao/ROCR-Runtime@7c63e71](https://github.com/GZGavinZhao/ROCR-Runtime/commit/7c63e7185d8fcf08537a278908946145f6231121)
> 
>     * [GZGavinZhao/clr@f675b9b](https://github.com/GZGavinZhao/clr/commit/f675b9b46d9f7bb8e003f4f47f616fa86a0b7a5e)
> 
>     * [GZGavinZhao/clr@e7dacf3](https://github.com/GZGavinZhao/clr/commit/e7dacf3a49b5ee7ffc5f9f334c616cc2067126c5)
> 
> 
> Tested with `llama-cpp` on gfx1032 and gfx90c.

Seeing a rocfft build failure with these applied:

./rocfft_aot_helper: symbol lookup error: /nix/store/lvk60n2samy3y4sr2nc5m4gj6kl1sqk2-clr-6.4.2/lib/libhiprtc.so.6: undefined symbol: _ZN3hip10CodeObject32isCodeObjectCompatibleWithDeviceENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES6_j
