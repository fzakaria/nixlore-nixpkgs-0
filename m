From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Unifying feature flag conventions in nixpkgs (enableXXX vs withXXX vs XXXSupport)
Date: Mon, 20 Oct 2025 18:22:41 +0000
Message-ID: <452987.c3423254411@nixpkgs.nixlore.dev>
In-Reply-To: <452987@nixpkgs.nixlore.dev>
References: <452987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452987#issuecomment-3423254411
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * RE: `{cuda,rocm}{Support,Capabilities}`
>   IMO belong in `hostPlatform` (and, thus, `{localS,crossS,s}ystem`) instead of `config`

That makes sense to me. Weakly held opinion: for now for ROCm it may make sense to leave just `rocmSupport` as in scope for this, as I'd like to move ROCm towards runtime binding ISA support and building shim libraries by default to fix unsustainable resource usage of all ISA builds; we may not want a bunch of churn around how ISA selection works.
