From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-umd: 0.9.6 -> 0.9.12
Date: Sun, 04 Oct 2026 20:23:50 +0000
Message-ID: <569742.rc4179178436@nixpkgs.nixlore.dev>
In-Reply-To: <569742.rc4174100569@nixpkgs.nixlore.dev>
References: <569742@nixpkgs.nixlore.dev> <569742.rc4174100569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569742#discussion_r4179178436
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

Those are hopefully for closed PRs.

The rationale is pretty simple: open PRs can be force pushed and commits can be eventually force pushed and vanish. Probably somewhere written in the contributing guide, can't remember, I only know this from PR reviews.
