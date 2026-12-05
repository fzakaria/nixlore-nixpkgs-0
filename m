From: "Borgvall" <Borgvall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vkd3d-proton: 3.0.1 -> 3.2, add derivation with DLLs
Date: Sat, 05 Dec 2026 16:23:39 +0000
Message-ID: <541792.rc4811988185@nixpkgs.nixlore.dev>
In-Reply-To: <541792.rc4632685464@nixpkgs.nixlore.dev>
References: <541792@nixpkgs.nixlore.dev> <541792.rc4632685464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541792#discussion_r4811988185
X-GitHub-Login: Borgvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vkd3d-proton/package.nix b/pkgs/by-name/vk/vkd3d-proton/package.nix
> @@ -4,47 +4,72 @@
> [...]
>    sources = callPackage ./sources.nix { };
> +
> +  # `stdenv'` is an explicit parameter (rather than pulling the mingw one via
> +  # pkgsCross.mingwW64.callPackage) so that nativeBuildInputs like `wine`
> +  # (needed for widl) stay bound to their plain build-platform derivation
> +  # instead of going through Nix's cross-splicing, which currently crashes
> +  # resolving wine's `wine32 = pkgsi686Linux.callPackage ...` under the mingw
> +  # target combination.

Done
