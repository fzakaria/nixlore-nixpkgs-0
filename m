From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: 1.99.1 -> 1.100.0
Date: Sun, 15 Nov 2026 19:00:51 +0000
Message-ID: <586088.rc4579754551@nixpkgs.nixlore.dev>
In-Reply-To: <586088.rc4564136794@nixpkgs.nixlore.dev>
References: <586088@nixpkgs.nixlore.dev> <586088.rc4564136794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586088#discussion_r4579754551
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -106,12 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      );
>      RUSTDOCFLAGS = "-A rustdoc::broken-intra-doc-links";
> -  }
> -  // lib.optionalAttrs ((lib.versions.majorMinor rustc.version) == "1.99") {
> -    # https://github.com/rust-lang/rust/issues/161742
> -    # https://github.com/rust-lang/rust/issues/163272
> -    # Default in built rustc is patched, still need to override the one from the unpatched prebuilt binaries
> -    RUST_MIN_STACK = 17 * 1024 * 1024;

ah, we see now. we were under the impression that `RUST_MIN_STACK` set the env var for rustc's session, but no, it's a feature of libstd itself: https://github.com/rust-lang/rust/blob/5f4effd579500175af844241eb179e756190f1e7/library/std/src/thread/mod.rs#L134-L136. i guess the llvm worker threads use the default of `RUST_MIN_STACK` until 0f125fae31e2edec291b23707f0ee9eed9753202 will provide an explicit size for them. will re-add it for now, then (well, maybe we'll push it back tomorrow morning once we finish build testing some other things).

(we're *hoping* this gets solved with 1.101.0. we do not want to keep this around long-term. so if this doesn't get fixed by 1.101.0, please report this upstream.)
