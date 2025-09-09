From: "glasgow-haskell-omelette" <glasgow-haskell-omelette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.0-rc.6 -> 0.5.0-rc.7
Date: Tue, 09 Sep 2025 14:33:52 +0000
Message-ID: <440963.c3271020102@nixpkgs.nixlore.dev>
In-Reply-To: <440963@nixpkgs.nixlore.dev>
References: <440963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440963#issuecomment-3271020102
X-GitHub-Login: glasgow-haskell-omelette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My understanding is that the runtime error is being caused because jemallocator (being used in continuwuity) and rocksdb both use different revisions of jemalloc. jemallocator uses https://github.com/tikv/jemalloc instead of whatever's there in nixpkgs.

honestly, not sure either. rust-jemalloc-sys is specifically configured to be compatible with jemallocator, so it's quite unlikely.

this one thinks that we should remove jemalloc from the build itself either way and only keep it as preload for the checks. preloading would then remain the default for the module/wrapper, but could be turned off *without* rebuilding continuwuity

it isn't sure whether there are some specific reasons as to why one would embed jemalloc at all, apart from LTO (which shouldn't do that much). in its opinion, the possibility of having different allocators in different parts of the program is a disaster. thus, it's in favor of switching everything to build for the system allocator and just replacing that system allocator.
