From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: pass target triple when cross-compiling
Date: Tue, 15 Sep 2026 04:33:53 +0000
Message-ID: <558886.rc4011956180@nixpkgs.nixlore.dev>
In-Reply-To: <558886.rc3996602869@nixpkgs.nixlore.dev>
References: <558886@nixpkgs.nixlore.dev> <558886.rc3996602869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558886#discussion_r4011956180
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -132,6 +132,9 @@
>      substitutions = {
>        libclang = (lib.getLib clang.cc);
>        inherit clang;
> +      targetFlag = lib.optionalString (
> +        stdenv.targetPlatform != stdenv.hostPlatform
> +      ) "--target=${stdenv.targetPlatform.config}";

For the usual native triples, you're right. I checked x86_64-linux and got identical macros and include paths with and without `--target`. I kept it conditional to limit this change to cross builds.

`stdenv.targetPlatform.config` is not always a valid Clang triple though. `powerpc64-linux`, for example, resolves to `powerpc64-unknown-linux-gnuabielfv1`, which Clang rejects. The cc-wrapper rewrites it to `powerpc64-unknown-linux-gnu` and adds `-mabi=elfv1`. We'd need to reuse that normalization before passing the target unconditionally. The current cross path needs the same follow-up for those POWER targets.
