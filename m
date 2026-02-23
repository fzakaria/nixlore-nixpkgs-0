From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: build from source on aarch64-darwin
Date: Mon, 23 Feb 2026 23:22:27 +0000
Message-ID: <444056.c3947895313@nixpkgs.nixlore.dev>
In-Reply-To: <444056@nixpkgs.nixlore.dev>
References: <444056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444056#issuecomment-3947895313
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what caused the zlib rpath issue when building LLVM, but https://github.com/JuliaLang/julia/commit/1b16a39648f78b75bf942d6bc72449296a0bd432 by itself did not fix the issue; there's an `-rpath` flag that was included in debug builds that I added that fixed the issue. (This should not in any way affect performance, idk why it was only in sanitize builds.)

Additionally, there was an issue building LLVM with Clang itself, I think there was either a Darwin SDK update (which changed the version of libcxx) or a Clang stdenv update that caused this breakage.

But this should be ready to merge now! (╯✧▽✧)╯
