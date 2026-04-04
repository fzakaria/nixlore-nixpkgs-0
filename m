From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multivnc: fix build failure; fix semver
Date: Sat, 04 Apr 2026 00:41:07 +0000
Message-ID: <506445.rc3034846586@nixpkgs.nixlore.dev>
In-Reply-To: <506445.rc3034837994@nixpkgs.nixlore.dev>
References: <506445@nixpkgs.nixlore.dev> <506445.rc3034837994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506445#discussion_r3034846586
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multivnc/package.nix b/pkgs/by-name/mu/multivnc/package.nix
> @@ -34,13 +34,12 @@ let
> [...]
> -    patches = [ ];
>    };
>  
>  in
>  stdenv.mkDerivation {
>    pname = "MultiVNC";
> -  version = "2.8.1";
> +  version = "0.6.0";

Yep, that's true. 

Although I am not sure what our next step should be. Should we change the rev to use the commit `db927bb` instead of `8922524` (In that case we will just change to `tag = "MultiVNC-${finalAttrs.version}";`), or should we change the version to `0.6.0-2024-10-20`?

I am thinking using the oldest commit would be the best option, but I am afraid that we are going to remove features that were used (in that case we could also update the package since it is outdated too...)
