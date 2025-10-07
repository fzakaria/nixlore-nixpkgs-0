From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace "yes" else "no" usages to lib.boolToYesNo
Date: Tue, 07 Oct 2025 22:35:57 +0000
Message-ID: <442387.rc2412085636@nixpkgs.nixlore.dev>
In-Reply-To: <442387.r3312141782@nixpkgs.nixlore.dev>
References: <442387@nixpkgs.nixlore.dev> <442387.r3312141782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442387#discussion_r2412085636
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
> @@ -123,10 +123,10 @@ let
>      ifneq \"\$(BuildFlavour)\" \"\"
>      include mk/flavours/\$(BuildFlavour).mk
>      endif
> -    BUILD_SPHINX_HTML = ${if enableDocs then "YES" else "NO"}
> +    BUILD_SPHINX_HTML = ${lib.toUpper (lib.boolToYesNo enableDocs)}

Please revert the changes at least in this file, they are a ridiculous obfuscation of what's going on. I also have zero interest in solving merge conflicts stemming from this change.
