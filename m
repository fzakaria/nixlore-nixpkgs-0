From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fints: 4.2.4 -> 5.0.0
Date: Wed, 18 Feb 2026 20:48:05 +0000
Message-ID: <478074.rc2824383074@nixpkgs.nixlore.dev>
In-Reply-To: <478074.rc2824258559@nixpkgs.nixlore.dev>
References: <478074@nixpkgs.nixlore.dev> <478074.rc2824258559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478074#discussion_r2824383074
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pretix-banktool/package.nix b/pkgs/by-name/pr/pretix-banktool/package.nix
> @@ -4,7 +4,27 @@
> [...]
> +    });
> +  };
> +  python = python3Packages.python.override (prevAttrs: {
> +    self = python3Packages.python;
> +    packageOverrides = lib.composeExtensions (prevAttrs.packageOverrides or (_: _: { })
> +    ) packageOverrides;
> +  });
> +  pythonPackages = python.pkgs;

n/m, I found https://github.com/NixOS/nixpkgs/blob/8e84cafcd9350ce11e3f630003b859d4c70a483a/lib/customisation.nix#L199-L207

`overrideScope` appears to transitively pin all dependencies of `pretix-banktool` to `fints_4`.

Changed in https://github.com/NixOS/nixpkgs/pull/478074/commits/6ada95aba66552e49a36951112571982739b7da0.
