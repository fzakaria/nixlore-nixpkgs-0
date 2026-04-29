From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] citrix-workspace: fix hdx webcam/mic, 25.08.10 -> 26.01.0
Date: Wed, 29 Apr 2026 12:15:00 +0000
Message-ID: <512848.rc3160874511@nixpkgs.nixlore.dev>
In-Reply-To: <512848.rc3159191732@nixpkgs.nixlore.dev>
References: <512848@nixpkgs.nixlore.dev> <512848.rc3159191732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512848#discussion_r3160874511
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1962,10 +1962,18 @@ with pkgs;
> [...]
> -  inherit (callPackage ../applications/networking/remote/citrix-workspace { })
> +  inherit
> +    (lib.mapAttrs (
> +      _: drv:
> +      drv.overrideAttrs {
> +        strictDeps = true;
> +        __structuredAttrs = true;
> +      }

Nixpkgs-vet still complains if its not at the top level iirc
