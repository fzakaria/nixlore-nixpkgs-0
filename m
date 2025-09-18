From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.llvm: use same LLVM version for bootstrap and override
Date: Thu, 18 Sep 2025 17:03:09 +0000
Message-ID: <443943.c3308584386@nixpkgs.nixlore.dev>
In-Reply-To: <443943@nixpkgs.nixlore.dev>
References: <443943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443943#issuecomment-3308584386
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CK things include `libllvm` code? TIL. I thought they were stuff to run on GPUs or something.

> I suppose it _might_ be more principled to make this a two stage bootstrap? (entirely boring stdenv, probably gcc) -> rocmLlvmPackages_boot without LTO -> rocmLlvmPackages with LTO, which is guaranteed to understand its own libllvm.

Right, that’s what makes sense to me. (Or if ROCm 7 reduces these builds significantly, maybe you don’t need to worry about LTO? Not that it’s not nice to have.)

However, agreed that it seems like a pain to do right now. I’m okay with this as an immediate fix.
