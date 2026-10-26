From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: use llvmPackages_23
Date: Mon, 26 Oct 2026 14:38:01 +0000
Message-ID: <578990.c6418752015@nixpkgs.nixlore.dev>
In-Reply-To: <578990@nixpkgs.nixlore.dev>
References: <578990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578990#issuecomment-6418752015
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in principle this seems fine; if we need it to unblock failures, i'd rather we go into 26.11 with a good state rather than a slightly broken rustc. tis a shame we couldn't globally adopt llvm 23, but oh well. consider this a +½ from us.

main thing we'd want before a full +1 is some broader testing. we've kicked some test builds of mostly-rust tools on x86_64-linux, and they seems completely fine. some darwin would be good as always, though. we'd also like for *someone* to get through a firefox build + a little bit of runtime testing before stamping this, as that involves heavy mixing of rustc and clang and we want to make sure there are no perverse interactions there. we'll throw our laptop at it, though since we can only do that at night it may be a day or three to get through that closure.

(edit: oh woops, i'm seeing now that firefox explicitly selects the llvm from rustc, so we shouldn't expect anything from mismatched llvm versions here. still going to run tests, though; that's a fairly important to get right and is a good test.)

we mostly brought up the concern about unifying the LLVMs because we recalled alyssa mentioning it on matrix at some point, but we do not have enough context nor the memory to recall details, so if someone who has the context can't come by and leave thoughts, we think this is fine.

(though building more than one llvm in typical staging builds for rustc and clang will be sad, plus adding an llvm that's outside of darwin stdenv. oh well, we do what we must.)

also cc @NixOS/llvm in case anyone over there has thoughts, though this is mostly a rust thing
