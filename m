From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.11] llvmPackages_22: init at 22.1.2
Date: Fri, 17 Apr 2026 17:45:59 +0000
Message-ID: <510867.c4270114792@nixpkgs.nixlore.dev>
In-Reply-To: <510867@nixpkgs.nixlore.dev>
References: <510867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510867#issuecomment-4270114792
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy I'm looking for some guidance on this one. I would like to backport LLVM 22 to 25.11 since Rust 1.95 is now based on LLVM 22 and NixOS 26.05 is still a while away. So I think it's worth having it there until then.

I was able to confirm that `clang_22` builds and runs on `aarch64-darwin` and `x86_64-linux`, however:
- CI is complaining about `strictDeps` and `__structuredAttrs` on the new LLVM 22 package set. Not sure if there's a way to opt out of this given it's just a another variant and the common base does not have these yet. I'd also rather not change the base as to avoid a full (staging) rebuild.
- I did not update `llvmPackages_latest` yet. I'm not sure what the policy there is for the stable channel. It doesn't look like anything depends on it, but some consumers might. Though I suppose it's expected for `_latest` to change at any time and potentially break things, so they shouldn't rely on that.
- I cherry-picked every commit for LLVM 22, starting with the rc-versions. Not sure if this was actually necessary or whether a single commit initing llvm 22 at 22.1.2 would have been fine.
