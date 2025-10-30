From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cudart-12.8.90.drv
Date: Thu, 30 Oct 2025 14:30:38 +0000
Message-ID: <456928.c3468321997@nixpkgs.nixlore.dev>
In-Reply-To: <456928@nixpkgs.nixlore.dev>
References: <456928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456928#issuecomment-3468321997
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@alexander-drabik](https://github.com/alexander-drabik) the error log shows your system being misconfigured or using the wrong package set: `hostPlatform.system = "i686-linux"`.
> 
> [@rldp](https://github.com/rldp) [@gu1u42](https://github.com/gu1u42) since [#437723](https://github.com/NixOS/nixpkgs/pull/437723) CUDA packages require `config.cudaSupport` be enabled. For additional info about why it’s marked as broken, run with `--show-trace --trace-verbose`: it’ll print failed assertions immediately before the error message.
> 
> See also:
> 
>     * [doc: add CUDA changes to 25.11 release notes #456510](https://github.com/NixOS/nixpkgs/pull/456510)
> 
>     * [check-meta: custom remediation messages #456908](https://github.com/NixOS/nixpkgs/pull/456908)

I'm also seeing this error. The error indicates that it's trying to build for `hostPlatform.system = "i686-linux"` but I don't have that set anywhere in my config. I only have the system set to `x86_64-linux`... 

I have `config.cudaSupprt = true` set.
