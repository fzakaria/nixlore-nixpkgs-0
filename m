From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: don't require knownVulnerabilities to be set
Date: Tue, 30 Jun 2026 11:03:08 +0000
Message-ID: <536830.rc3498208013@nixpkgs.nixlore.dev>
In-Reply-To: <536830.rc3497379008@nixpkgs.nixlore.dev>
References: <536830@nixpkgs.nixlore.dev> <536830.rc3497379008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536830#discussion_r3498208013
X-GitHub-Login: gepbird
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

It was added 4 weeks ago in https://github.com/NixOS/nixpkgs/pull/514575.
I'd still keep it, since we keep package rename and drop aliases for months if not years, but it's not directly comparable since it's an interface change, shorter time could be fine too.
I'm not too opposed to removing it, in that case remove the related code from pnpm/generic.nix and do this in a new PR, since I don't think the hack drop should be backported while the change this PR currently is making should be backported.
cc @aduh95
