From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Mon, 19 Oct 2026 11:05:37 +0000
Message-ID: <519313.rc4313073490@nixpkgs.nixlore.dev>
In-Reply-To: <519313.rc4307241713@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.rc4307241713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r4313073490
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/nvidia-source-hashes/default.nix b/maintainers/scripts/nvidia-source-hashes/default.nix
> @@ -0,0 +1,286 @@
> [...]
> +              )
> +            else if lib.isAttrs value then
> +              lib.concatMap (name: walk inPassthru (path ++ [ name ]) value.${name}) (builtins.attrNames value)
> +            else
> +              [ ]
> +          );
> +        in
> +        if step.success then step.value else [ ];

Failures are collected with their path, and the script prints them and exits non-zero instead of returning `[]`. A path this host does not have is not counted: those belong to the platform passes, and the checks cut them anyway for want of a source to transplant a URL onto.
