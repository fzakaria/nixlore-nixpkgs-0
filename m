From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests: respect meta.hydraPlatforms
Date: Fri, 27 Mar 2026 09:52:14 +0000
Message-ID: <503721.rc3000023589@nixpkgs.nixlore.dev>
In-Reply-To: <503721.rc2994845880@nixpkgs.nixlore.dev>
References: <503721@nixpkgs.nixlore.dev> <503721.rc2994845880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503721#discussion_r3000023589
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -58,12 +63,17 @@ let
> [...]
> -              ${system} = hydraJob config.driver;
> -            };
> +          let
> +            inherit (config) driver;
> +          in
> +          lib.optionalAttrs (builtins.elem system (getPlatforms driver)) (
> +            if attrNamesOnly then
> +              hydraJob driver

`callTest` needs to be burned down, and be replaced by a simpler solution. (which will in turn be easier to do after https://github.com/NixOS/nixpkgs/issues/386873)

I've worked on stuff involving `callTest` before and I consistently fail to reason about the multiple ways in which it is called, in which it is defined, and how those all interact.

I would review this, but it'd be a worthless review, or it'd be a research project.
I suggest throwing the spaghetti at the wall with a lot of force for the time being.
