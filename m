From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: pass target triple when cross-compiling
Date: Wed, 09 Sep 2026 02:27:32 +0000
Message-ID: <558886.rc3964093038@nixpkgs.nixlore.dev>
In-Reply-To: <558886.rc3963575289@nixpkgs.nixlore.dev>
References: <558886@nixpkgs.nixlore.dev> <558886.rc3963575289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558886#discussion_r3964093038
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

TIL. Thanks! I'll send a follow-up PR.
