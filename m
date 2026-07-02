From: "xoconoch" <xoconoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Thu, 02 Jul 2026 11:43:58 +0000
Message-ID: <536489.rc3512733405@nixpkgs.nixlore.dev>
In-Reply-To: <536489.rc3511222798@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.rc3511222798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3512733405
X-GitHub-Login: xoconoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/openscad-packages.nix b/pkgs/top-level/openscad-packages.nix
> @@ -0,0 +1,13 @@
> [...]
> +}:
> +
> +lib.makeScope newScope (
> +  self:
> +  lib.recurseIntoAttrs {
> +    inherit openscad buildOpenSCADPackage;
> +  }
> +)

But openscad itself won't be a part of  `openscadPackages`, so it will grab whatever that set ends up being after extending it with `overrideScope`, right? It seems to me like that is the behavior in the nix-shell I shared earlier.
