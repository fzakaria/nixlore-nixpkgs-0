From: "jzila" <jzila@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ctranslate2: move to by-name, cleanup, fix CMake 4 compatibility
Date: Tue, 07 Oct 2025 14:10:16 +0000
Message-ID: <449460.rc2410781030@nixpkgs.nixlore.dev>
In-Reply-To: <449460.patch.127236cb7260@nixpkgs.nixlore.dev>
References: <449460@nixpkgs.nixlore.dev> <449460.patch.127236cb7260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449460#discussion_r2410781030
X-GitHub-Login: jzila
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctranslate2/package.nix b/pkgs/by-name/ct/ctranslate2/package.nix
> @@ -56,6 +56,9 @@ stdenv'.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "WITH_OPENBLAS" withOpenblas)
>      (lib.cmakeBool "WITH_RUY" withRuy)
>      (lib.cmakeBool "WITH_MKL" withMkl)
> +
> +    # Fix CMake 4 compatibility
> +    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")

Suggest setting to 3.10 since 3.5 is going to be deprecated imminently.
