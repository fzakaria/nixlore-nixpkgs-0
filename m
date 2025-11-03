From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.90.0 -> 1.91.0
Date: Mon, 03 Nov 2025 15:50:06 +0000
Message-ID: <457185.c3481219452@nixpkgs.nixlore.dev>
In-Reply-To: <457185@nixpkgs.nixlore.dev>
References: <457185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457185#issuecomment-3481219452
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried `pkgsCross.aarch64-multiplatform.fd` after asking what other packages we should try on Matrix, running into trouble with `aarch64-unknown-linux-gnu-rustc-1.91.0`:
```
    Finished `dev` profile [unoptimized] target(s) in 23.25s
WARNING: The `change-id` is missing in the `bootstrap.toml`. This means that you will not be able to track the major changes made to the bootstrap configurations.
NOTE: to silence this warning, add `change-id = 146435` or `change-id = "ignore"` at the top of `bootstrap.toml`
WARNING: Using a potentially old librustc. This may not behave well.
WARNING: Use `--keep-stage-std` if you want to rebuild the compiler when it changes
ERROR: Unable to find the stamp file /build/rustc-1.91.0-src/build/x86_64-unknown-linux-gnu/stage1-rustc/x86_64-unknown-linux-gnu/release/.librustc-stamp, did you try to keep a nonexistent build stage?
```
[full logs](https://gist.github.com/nekowinston/f2c1ddf22169f021c96b735a166d403c)

Edit: just found https://github.com/NixOS/nixpkgs/pull/395734#issuecomment-2779527501, maybe we just need the same for stage-1?
