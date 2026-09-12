From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: pass target triple when cross-compiling
Date: Sat, 12 Sep 2026 15:04:21 +0000
Message-ID: <558886.rc3996602869@nixpkgs.nixlore.dev>
In-Reply-To: <558886.patch.44869a3612a4@nixpkgs.nixlore.dev>
References: <558886@nixpkgs.nixlore.dev> <558886.patch.44869a3612a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558886#discussion_r3996602869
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

more a question than a suggestion really, but: is there a particular reason not to pass this unconditionally? afaik clang can handle when --target is equal to the host platform just fine, and it seems to me that there's little harm to providing that information when it's not needed. it just would make our cross and native paths even closer, which ime is always a good thing for making sure cross happens "naturally" (see: strictDeps). is there some behavior that changes if we pass `--target` even for native builds?
