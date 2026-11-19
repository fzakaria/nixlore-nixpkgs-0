From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: fix build with Triton 3.9
Date: Thu, 19 Nov 2026 19:48:15 +0000
Message-ID: <589629.c7020369116@nixpkgs.nixlore.dev>
In-Reply-To: <589629@nixpkgs.nixlore.dev>
References: <589629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589629#issuecomment-7020369116
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/354285616

so build failed due to log size limit, which is probably caused by this warning repeating every single line
```
UserWarning: TRITON_DEFAULT_FP_FUSION is unset: defaulting to FP fusion ENABLED for backward compatibility in Triton 3.9. The default will change to DISABLED in Triton 3.10; set TRITON_DEFAULT_FP_FUSION=1 to keep fusion enabled or =0 to adopt the new default early and silence this warning.
```
do we need to set `env.TRITON_DEFAULT_FP_FUSION = "1"` as well?

@anund thank you for your work! I am afraid all these big updates require Luna's attention, but she seems to have been busy lately. Sadly, even older rocm version breaks from time to time, and it is not easy to find someone who can merge small fixes like this one. rocmPackages_10 will definitely take a while :c
