From: "xilec" <xilec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Wed, 08 Apr 2026 15:16:34 +0000
Message-ID: <507754.c4207342058@nixpkgs.nixlore.dev>
In-Reply-To: <507754@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4207342058
X-GitHub-Login: xilec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Update:** Found the root cause of the Vulkan issue — it's not related to shaderc or nixpkgs version at all.

In `BINDGEN_EXTRA_CLANG_ARGS`, the glibc include path must use the `dev` output:

```nix
# Wrong (causes bindgen to generate incomplete Vulkan bindings):
BINDGEN_EXTRA_CLANG_ARGS = "... -isystem ${stdenv.cc.libc}/include";

# Correct:
BINDGEN_EXTRA_CLANG_ARGS = "... -isystem ${stdenv.cc.libc.dev}/include";
```

Without `.dev`, bindgen can't find `stdio.h` and silently falls back to bundled bindings that lack Vulkan symbols.

With this fix, Handy builds with full Vulkan support and all models work correctly. So the `whisper-vulkan` feature does **not** need to be disabled.

**Also:** `substituteInPlace` for `libappindicator-sys` fails because the glob `$cargoDepsCopy/libappindicator-sys-*/src/lib.rs` doesn't match the new vendor directory structure (`source-registry-0/...`). Same issue you already fixed for `ferrous-opencc` with `find` — needs the same treatment:

```nix
find $cargoDepsCopy -path "*/libappindicator-sys-*/src/lib.rs" \
  -exec sed -i \
    's|libayatana-appindicator3.so.1|${libayatana-appindicator}/lib/libayatana-appindicator3.so.1|' \
    {} \;
```

**Regarding `frontendDeps` FOD hash:** the hash will differ across platforms because `bun install` downloads platform-specific binaries (e.g. `@esbuild/linux-x64` vs `@esbuild/darwin-arm64`). A hash computed on aarch64-darwin won't match on x86_64-linux. You'd need per-platform hashes to make this work.

The Handy repo already ships [bun2nix](https://github.com/nix-community/bun2nix) integration (`.nix/bun.nix`) which avoids this problem — it's generated from `bun.lock` and contains hashes for all platforms, then downloads only what's needed at build time.

**Tested with both fixes on your branch — Handy builds and runs with Vulkan GPU acceleration on NixOS x86_64-linux.**
