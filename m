From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.riscv64.gjs
Date: Sat, 12 Sep 2026 22:10:50 +0000
Message-ID: <480547.c5649020899@nixpkgs.nixlore.dev>
In-Reply-To: <480547@nixpkgs.nixlore.dev>
References: <480547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480547#issuecomment-5649020899
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I retested this against current master. It now fails earlier in SpiderMonkey because [Rust 1.98 added OpenEmbedded/Yocto targets][1], and Mozilla selects `riscv64-oe-linux-gnu` instead of `riscv64gc-unknown-linux-gnu`.

Mozilla tracked this as [bug 2053518][2] and fixed it in [this commit][3]. With that fix applied, `pkgsCross.riscv64.gjs` built successfully.

I couldn't reproduce the original `g-ir-scanner` `SIGSEGV`, so that part looks resolved. The SpiderMonkey regression should be handled separately.

[1]: https://github.com/rust-lang/rust/pull/157650
[2]: https://bugzilla.mozilla.org/show_bug.cgi?id=2053518
[3]: https://github.com/mozilla-firefox/firefox/commit/1ecaa12836a69896dd6702fb5ed5e13979399371
