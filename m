From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: fix build with Triton 3.9
Date: Fri, 20 Nov 2026 04:11:45 +0000
Message-ID: <589629.c7030166024@nixpkgs.nixlore.dev>
In-Reply-To: <589629@nixpkgs.nixlore.dev>
References: <589629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589629#issuecomment-7030166024
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can confirm `env.TRITON_DEFAULT_FP_FUSION = "1"` silences the warning. At first glance 1 looks like the right value.

Confirm too. Disabling FP fusion might introduce additional build failures in this or subsequent packages (shouldn't), so keeping the used default is the right way.

On the toggle itself, it enables(1)/disables(0) floating-point fused multiply-add. FMA offers better numerical accuracy with improved performance (`a*b+c` in one operation), therefore enabling it IMHO is better. If I understood correctly, they disable it, because it's an implicit compiler choice whether to emit or not FMA in particular case, which makes the result "impure" and unpredictable. Strictly speaking, yes, but the difference is negligible and mostly matters during testing (I presume the initial reason), which doesn't justify the change for me.

PS: I have no sufficient expertise in the topic.
