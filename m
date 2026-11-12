From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen-unwrapped: use clang from rustc instead of rustPlatform
Date: Thu, 12 Nov 2026 15:16:09 +0000
Message-ID: <586150.r5876916406@nixpkgs.nixlore.dev>
In-Reply-To: <586150@nixpkgs.nixlore.dev>
References: <586150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586150#pullrequestreview-5876916406
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

slightly cursed/confusing, but does make sense to me once i realize that `rustPlatform`'s compilers are designed to match the compiler used to build packages in this package set while `rustc`/`clang` here need to refer to the package set that bindgen is used in. can confirm this fixes building of packages that use `pkgsCross.aarch64-multiplatform.aws-lc`, e.g. `pkgsCross.aarch64-multiplatform.zola`, while they were broken before. thanks!

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
