From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_140: Add patch to support powerpc64-*-gnuabielfv* triplet format
Date: Sat, 29 Aug 2026 21:36:25 +0000
Message-ID: <462576.rc3887742567@nixpkgs.nixlore.dev>
In-Reply-To: <462576.rc3792468583@nixpkgs.nixlore.dev>
References: <462576@nixpkgs.nixlore.dev> <462576.rc3792468583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462576#discussion_r3887742567
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
> @@ -52,6 +52,9 @@ stdenv.mkDerivation (finalAttrs: {
>      # use pkg-config for all systems
>      ./always-check-for-pkg-config-128.patch
>      ./allow-system-s-nspr-and-icu-on-bootstrapped-sysroot-128.patch
> +
> +    # Add support for --rust-{host,target}-triplet
> +    ./add-rust-triplet-options.patch

Rustc 1.98 officially supports a new triplet that should cover the main problem case that requires this patch & other workarounds (nonstandard `powerpc64-unknown-linux-gnuabielfv2` triplet on our C/C++ compilers).

Once Rust 1.98 is in Nixpkgs, and #493084 has us caught up with the new triplet (I'll repurpose that PR, since adding support for that triplet in rustc was basically its purpose), I'll try to add a translation of C/C++ `powerpc64-unknown-linux-gnuabielfv*` -> Rust `powerpc64-unknown-linux-gnu*` to the already-existing arch-specific code in `detect_rustc_target`.

I think that should then be acceptable for upstream submission & inclusion, since we can point them to the triplet suffix code in GCC and the triplet spec files in rustc.
