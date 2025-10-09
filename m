From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write{,-bin}: update, add update script, and refactor
Date: Thu, 09 Oct 2025 11:32:40 +0000
Message-ID: <437318.rc2416479848@nixpkgs.nixlore.dev>
In-Reply-To: <437318.patch.372dbae6e415@nixpkgs.nixlore.dev>
References: <437318@nixpkgs.nixlore.dev> <437318.patch.372dbae6e415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437318#discussion_r2416479848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write/package.nix b/pkgs/by-name/st/styluslabs-write/package.nix
> @@ -7,53 +7,38 @@
> [...]
> -    # Delete .git folder for better reproducibility
> -    # TODO: fix GITCOUNT is always 1 but is not used in Linux Build anyway
> -    postFetch = ''
> -      cd $out
> -      git rev-parse --short HEAD > $out/GITREV
> -      git rev-list --count HEAD > $out/GITCOUNT
> -      rm -rf $out/.git
> -    '';

This pattern is actually pretty neat and widely accepted and way easier than a custom update script.
