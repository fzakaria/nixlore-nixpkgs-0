From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dexed: Fix darwin build
Date: Sun, 17 May 2026 16:04:04 +0000
Message-ID: <521027.rc3254938219@nixpkgs.nixlore.dev>
In-Reply-To: <521027.rc3254817852@nixpkgs.nixlore.dev>
References: <521027@nixpkgs.nixlore.dev> <521027.rc3254817852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521027#discussion_r3254938219
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dexed/package.nix b/pkgs/by-name/de/dexed/package.nix
> @@ -27,6 +28,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-9EbaME3kw2ptCWpaV9CnM0j5HOof264s5iFoOTcjwNg=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Unless something has changed since the last time I tried to understand our rules, we consider commits from still-unmerged PRs/MRs to upstream to fall under the

> - has a high chance to disappear in the future due to unstable or unreliable URLs

case for vendoring patches: [/pkgs/README.md#vendoring-patches](https://github.com/NixOS/nixpkgs/blob/dd205a3d2fe54fef4852742a0f8b55a5a787a383/pkgs/README.md#vendoring-patches)
