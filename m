From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdlog: fix musl build
Date: Sat, 07 Mar 2026 13:28:08 +0000
Message-ID: <495483.rc2899732038@nixpkgs.nixlore.dev>
In-Reply-To: <495483.patch.e783cdf76a45@nixpkgs.nixlore.dev>
References: <495483@nixpkgs.nixlore.dev> <495483.patch.e783cdf76a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495483#discussion_r2899732038
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spdlog/package.nix b/pkgs/by-name/sp/spdlog/package.nix
> @@ -25,6 +25,15 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-bL3hQmERXNwGmDoi7+wLv/TkppGhG6cO47k1iZvJGzY=";
>    };
>  
> +  patches = [
> +    (fetchurl {
> +      # Remove when updating past 1.17.0. Fixes `pkgsMusl.spdlog` build.
> +      url = "https://github.com/gabime/spdlog/commit/574e27c294d12c6ee895ce1f495f7ae994195d3d.patch?full_index=1";

This commit is not upstream.  https://github.com/gabime/spdlog/commit/0f7562a0f9273cfc71fddc6ae52ebff7a490fa04 is the commit in upstream's v1.x branch.
