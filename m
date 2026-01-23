From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell, nushellPlugins: 0.109.1 -> 0.110.0, move from `pkgs/shells` to `pkgs/by-name`
Date: Fri, 23 Jan 2026 08:54:01 +0000
Message-ID: <482961.rc2720292719@nixpkgs.nixlore.dev>
In-Reply-To: <482961.patch.2c0617ed829b@nixpkgs.nixlore.dev>
References: <482961@nixpkgs.nixlore.dev> <482961.patch.2c0617ed829b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482961#discussion_r2720292719
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9606,13 +9606,6 @@ with pkgs;
> [...]
>      };
>  
> -  nushell = callPackage ../shells/nushell { };
> -
> -  nushellPlugins = recurseIntoAttrs (
> -    callPackage ../shells/nushell/plugins {
> -    }
> -  );

I guess this either is still needed, or needs to be converted to something adequate in `pkgs/by-name/nu/nushellPlugins/package.nix` to fix the error thrown by `nixpkgs-vet`.
