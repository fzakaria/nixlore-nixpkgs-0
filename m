From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: pass target triple when cross-compiling
Date: Tue, 15 Sep 2026 13:53:41 +0000
Message-ID: <558886.rc4016359277@nixpkgs.nixlore.dev>
In-Reply-To: <558886.rc3996602869@nixpkgs.nixlore.dev>
References: <558886@nixpkgs.nixlore.dev> <558886.rc3996602869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558886#discussion_r4016359277
X-GitHub-Login: OPNA2608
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

I've suggested in https://github.com/NixOS/nixpkgs/issues/473862#issuecomment-5594027785 that we could maybe pull the fixes to the Clang triplet & ABI flags for an `stdenv.*Platform` (rn specific to glibc powerpc64-linux) from the Clang-specific bits of the cc-wrapper into an attribute of the platform itself. That way, we could use the same fixes in the cc-wrapper and in any other parts that result in calls to unwrapped Clang tool like here.
