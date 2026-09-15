From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: pass target triple when cross-compiling
Date: Tue, 15 Sep 2026 13:48:29 +0000
Message-ID: <558886.rc4016305328@nixpkgs.nixlore.dev>
In-Reply-To: <558886.rc3996602869@nixpkgs.nixlore.dev>
References: <558886@nixpkgs.nixlore.dev> <558886.rc3996602869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558886#discussion_r4016305328
X-GitHub-Login: whispersofthedawn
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

ah, i see. if that's not something we can fix now and so this is just to make it minimally broken, that makes sense. would be good to fix for the future. thanks for the explanation!
