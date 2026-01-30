From: "jeafleohj" <jeafleohj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.89.0 -> 0.92.0
Date: Fri, 30 Jan 2026 11:56:47 +0000
Message-ID: <483705.c3823338429@nixpkgs.nixlore.dev>
In-Reply-To: <483705@nixpkgs.nixlore.dev>
References: <483705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483705#issuecomment-3823338429
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, now I get it. Thanks, for pointing that out. What I still don't understand is why does the build on darwin succeed?

My understanding is that on macOS a different C toolchain is used (Apple Clang), which is generally less strict in this case, so the BoringSSL build does not fail on warnings.

On Linux under Nix, the toolchain is stricter and certain warnings are promoted to errors during the BoringSSL build. This is why it fails there but not on Darwin.

In nixpkgs, BoringSSL itself is built with explicit compiler flags https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/bo/boringssl/package.nix#L33-L41, and by aligning the environment/flags accordingly, in theory this should now allow the build to succeed under Nix as well.


> Probably this is related: [openai/codex#10044](https://github.com/openai/codex/issues/10044)

Yes, they are related. That issue also mentions compiler flags and the need to relax them to avoid build failures, which is the same situation here under Nix.


> Sorry, I actually didn't mean to make a PR for #485283 , as I really didn't look at it closely, but I was able to get this to work (for me) with some pretty simple changes. I'll leave it up for now in case its useful, but feel free to close.

Thanks for looking into this. I checked your PR and noticed that the main difference compared to this one is the use of `rustPlatform.bindgenHook`.

I also tried running `nixpkgs-review` on a Linux machine with 16 GB of RAM, but the build gets terminated due to memory exhaustion, so I couldn’t fully validate the effect locally.

Could you share what `rustPlatform.bindgenHook` improved in your setup, and which part of the build it helped with?
