From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbgpd: 6.8p0 -> 9.0 (+ refactorings)
Date: Sat, 25 Apr 2026 15:48:18 +0000
Message-ID: <509502.rc3142192175@nixpkgs.nixlore.dev>
In-Reply-To: <509502.rc3137969667@nixpkgs.nixlore.dev>
References: <509502@nixpkgs.nixlore.dev> <509502.rc3137969667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509502#discussion_r3142192175
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openbgpd/package.nix b/pkgs/by-name/op/openbgpd/package.nix
> @@ -1,61 +1,25 @@
> [...]
> +  clangStdenv,
> +  fetchurl,
> +  libevent,
>  }:
> +# Use clang instead of gcc because that issues way less warnings.
> +# Besides, OpenBSD devs generally prefer clang over gcc, so it is more likely
> +# that the entire compilation is more tested using clang from an upstream POV.
> +clangStdenv.mkDerivation rec {

Done!
