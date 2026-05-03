From: "Seercat3160" <Seercat3160@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.7.13 -> 2.7.14
Date: Sun, 03 May 2026 09:24:54 +0000
Message-ID: <515766.c4365847939@nixpkgs.nixlore.dev>
In-Reply-To: <515766@nixpkgs.nixlore.dev>
References: <515766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515766#issuecomment-4365847939
X-GitHub-Login: Seercat3160
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I don't think this should be merged.~~

Looking through the build logs on drupol's build run, here's what I see.
(I've also started a nixpkgs-review-gha [run](https://github.com/Seercat3160/nixpkgs-review-gha/actions/runs/25275417251) as well to have a 2nd go at the darwin builds).

- `x86_64-linux` and `aarch64-linux` both fail in `rusty-v8`'s checkPhase.
  - Both get a SIGABRT while running `tests/slots.rs`, with the message `../../../../third_party/libc++/src/include/__vector/vector.h:416: libc++ Hardening assertion __n < size() failed: vector[] index out of bounds`.
  - This is probably just the flaky tests that we've seen with deno/rusty-v8 since nixpkgs started building them from source, recent Hydra runs have had varying success with similar errors on failures.
  - [ofborg was able to build these](https://logs.ofborg.org/?attempt_id=c4459bc4-36b8-4f17-848f-90c3e34b765c&key=nixos%2Fnixpkgs.515766)
  - I was able to build `deno` from this PR locally.
- Here's my main concern, though: `x86_64-darwin` and `aarch64-darwin` also fail to build `rusty-v8`, but as far as I can tell they are failing in the build, rather than test
  - Both have messages at the end of that log with something like `error: could not exec the linker ../../../../build/toolchain/apple/linker_driver.py` `Operation not permitted (os error 1)`
  - I'm less familiar with darwin and how nixpkgs handles it, but that doesn't look to me like something that'll just fix itself if Hydra gets lucky (unlike the flaky tests, although those warrant someone better than myself having a look too)

Please feel free to convince me otherwise, I'm just here to try to avoid a repeat of the last week or so of deno (and dependant packages) not being cached on unstable.

Updated: seems that Darwin thing is preexisting. I'm fine to merge if others want to.
