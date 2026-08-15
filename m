From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages.buildRPackage: remove unneeded deps
Date: Sat, 15 Aug 2026 10:10:53 +0000
Message-ID: <552702.rc3789156304@nixpkgs.nixlore.dev>
In-Reply-To: <552702.patch.16eadf108d62@nixpkgs.nixlore.dev>
References: <552702@nixpkgs.nixlore.dev> <552702.patch.16eadf108d62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552702#discussion_r3789156304
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -219,7 +217,6 @@ let
>      lib.mapAttrs (
>        name: value:
>        (builtins.getAttr name old).overrideAttrs (attrs: {
> -        nativeBuildInputs = (attrs.nativeBuildInputs or [ ]) ++ value;
>          propagatedBuildInputs = (attrs.propagatedBuildInputs or [ ]) ++ value;
>        })

I removed the `nativeBuildInputs` line because we only put R deps into `propagatedBuildInputs` now
