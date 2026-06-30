From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: don't require knownVulnerabilities to be set
Date: Tue, 30 Jun 2026 11:31:14 +0000
Message-ID: <536830.rc3498360671@nixpkgs.nixlore.dev>
In-Reply-To: <536830.rc3497379008@nixpkgs.nixlore.dev>
References: <536830@nixpkgs.nixlore.dev> <536830.rc3497379008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536830#discussion_r3498360671
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
> @@ -72,12 +72,13 @@ let
>  
>    callPnpm =
>      variant:
> -    callPackage ./generic.nix {
> -      inherit (variant) version hash;
> -      knownVulnerabilities = variant.knownVulnerabilities or [ ];
> -      #FIXME: remove this hack in a future version.
> -      nodejs = null; # Passing null to detect out-of-tree overrides

Yeah IMO it makes sense to keep it a while longer
