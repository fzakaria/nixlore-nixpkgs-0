From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {darwin.*,overrideSDK}: convert compatibility stubs to throws
Date: Sat, 16 Aug 2025 02:48:08 +0000
Message-ID: <429387.rc2280149663@nixpkgs.nixlore.dev>
In-Reply-To: <429387.patch.2e3fd465bead@nixpkgs.nixlore.dev>
References: <429387@nixpkgs.nixlore.dev> <429387.patch.2e3fd465bead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429387#discussion_r2280149663
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-aliases.nix b/pkgs/top-level/darwin-aliases.nix
> @@ -45,13 +45,15 @@ let
>      n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))
>    );
>  
> -  # Old Darwin pattern stubs; remove these by 25.11.
> +  # Old Darwin pattern stubs; converted to throws in 25.11.
>  
> -  mkStub = pkgs.callPackage ../os-specific/darwin/apple-sdk/mk-stub.nix { };
> +  mkThrow =

Is this meant to be exposed? Should it be in a let block instead?
