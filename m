From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_140: Add patch to support powerpc64-*-gnuabielfv* triplet format
Date: Mon, 16 Nov 2026 15:24:13 +0000
Message-ID: <462576.rc4587652950@nixpkgs.nixlore.dev>
In-Reply-To: <462576.rc3792468583@nixpkgs.nixlore.dev>
References: <462576@nixpkgs.nixlore.dev> <462576.rc3792468583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462576#discussion_r4587652950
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

Changed the patch to instead just translate C triplet -> rustc triplet like our `stdenv.*Platform.rust.rustcTarget` does, and opened an issue about this upstream with the patch attached: https://bugzilla.mozilla.org/show_bug.cgi?id=2093443

Cross to both ELF ABI targets worked, will undraft when I've had the chance to build this natively.
