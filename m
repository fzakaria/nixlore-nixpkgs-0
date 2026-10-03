From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-umd: 0.9.6 -> 0.9.12
Date: Sat, 03 Oct 2026 17:46:55 +0000
Message-ID: <569742.rc4174185177@nixpkgs.nixlore.dev>
In-Reply-To: <569742.rc4174100569@nixpkgs.nixlore.dev>
References: <569742@nixpkgs.nixlore.dev> <569742.rc4174100569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569742#discussion_r4174185177
X-GitHub-Login: ju1m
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

@SuperSandro2000, I'm genuinely curious, could you please tell me the rationale for your request? or where this is explained? because I see many examples of `fetchpatch2` being used in Nixpkgs to fetch the patch of PRs.
Is it because the commit would be suppressed if force-pushed?
