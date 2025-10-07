From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Tue, 07 Oct 2025 13:22:09 +0000
Message-ID: <440273.c3376875974@nixpkgs.nixlore.dev>
In-Reply-To: <440273@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#issuecomment-3376875974
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy thank you for the awesome work in this PR!

Regarding Slang, I agree with your and @niklaskorz's assessment that it's not a high priority:

> Cool, thank you for the pointer! That is one of the packages I was most worried about so it is good to hear it at least won't be getting any more broken. I think I did not spend too long seeing how much work it would be to get it building with newer LLVM versions, so it's possible that it might be an upstreamable patch away from working. But I lack the context to know whether it'd be worth the energy, beyond what they have written down in [their docs](https://github.com/shader-slang/slang/blob/5500f11768d4d93eef4dfcecf0821fee747bf1a4/docs/cpu-target.md#slang-llvm). I suppose if it's like most use cases for shaders then CPU execution isn't a priority.

In case someone does decide to try that in the future, though, shader-slang/slang#8038 should be a good starting point. Here are the upstream LLVM changes that accounts for:

- llvm/llvm-project@ed98c1b37661b0795a5e34517941485f0f0688d1
- llvm/llvm-project@93471e65df48372ee59bd0c2f8ba58a254ba1ca5
- llvm/llvm-project@16dcbb53dc7968a3752661aac731172ebe0faf64
- llvm/llvm-project@8b1771bd9f304be39d4dcbdcccedb6d3bcd18200
- llvm/llvm-project@5746002ebb9c3d02be408edf13c2edc39aecf591
- llvm/llvm-project#72237

As I mentioned in https://github.com/shader-slang/slang/pull/8028#issuecomment-3145758261, that PR did build successfully, but some of the tests did not pass, which is why it wasn't merged back then.
