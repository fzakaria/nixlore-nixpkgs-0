From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetragon: 1.7.1 -> 1.8.0, versionCheckHook
Date: Sat, 07 Nov 2026 00:29:00 +0000
Message-ID: <583466.rc4499073969@nixpkgs.nixlore.dev>
In-Reply-To: <583466.patch.769e9353d589@nixpkgs.nixlore.dev>
References: <583466@nixpkgs.nixlore.dev> <583466.patch.769e9353d589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583466#discussion_r4499073969
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetragon/package.nix b/pkgs/by-name/te/tetragon/package.nix
> @@ -3,28 +3,30 @@
>    stdenv,
>    fetchFromGitHub,
>    pkg-config,
> -  go,
> -  llvm,
> -  clang_20,
> +  go_1_27,

Could you use `go_latest` here, or add a comment explaining why Go 1.27 needs to be pinned?

According to the [Go toolchain policy](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/README.md#go-toolchainbuilder-upgrade-policy), pinned Go versions are generally intended for packages that are known to break with newer toolchains. I don't see a specific reason why Tetragon would need this.
