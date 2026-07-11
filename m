From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyfuse3: Fix cross-compilation
Date: Sat, 11 Jul 2026 22:25:54 +0000
Message-ID: <524083.rc3565147060@nixpkgs.nixlore.dev>
In-Reply-To: <524083.patch.6f7c0ea9c6e7@nixpkgs.nixlore.dev>
References: <524083@nixpkgs.nixlore.dev> <524083.patch.6f7c0ea9c6e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524083#discussion_r3565147060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfuse3/default.nix b/pkgs/development/python-modules/pyfuse3/default.nix
> @@ -26,6 +27,17 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    # Fix cross compilation by using PKG_CONFIG env variable instead
> +    # of hardcoded binary name
> +    # https://github.com/libfuse/pyfuse3/pull/148
> +    (fetchpatch {
> +      url = "https://github.com/libfuse/pyfuse3/commit/a37b18ea421eb20391d0b900844f0c04054247e6.patch";

Please vendor the patch as https://github.com/libfuse/pyfuse3/pull/148 is not merged, yet
