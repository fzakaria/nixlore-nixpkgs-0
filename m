From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-umd: 0.9.6 -> 0.9.12
Date: Sat, 03 Oct 2026 17:19:44 +0000
Message-ID: <569742.rc4174100569@nixpkgs.nixlore.dev>
In-Reply-To: <569742.patch.6b8e907be23a@nixpkgs.nixlore.dev>
References: <569742@nixpkgs.nixlore.dev> <569742.patch.6b8e907be23a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569742#discussion_r4174100569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-umd/package.nix b/pkgs/by-name/tt/tt-umd/package.nix
> @@ -40,8 +41,12 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    patches = [
> -    # https://github.com/tenstorrent/tt-umd/pull/2187
> -    ./fix-targets.patch
> +    # https://github.com/tenstorrent/tt-umd/pull/3593
> +    (fetchpatch2 {
> +      name = "link-shared-yaml-cpp-into-baremetal-tests.patch";

We must vendor open PRs
