From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildgrid: init at 0.8.11
Date: Mon, 28 Sep 2026 13:05:42 +0000
Message-ID: <528618.rc4122471200@nixpkgs.nixlore.dev>
In-Reply-To: <528618.patch.e6f5f8031650@nixpkgs.nixlore.dev>
References: <528618@nixpkgs.nixlore.dev> <528618.patch.e6f5f8031650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528618#discussion_r4122471200
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildgrid/package.nix b/pkgs/by-name/bu/buildgrid/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +      tag = "REL_${lib.replaceStrings [ "." ] [ "_" ] version}";
> +      hash = "sha256-F40bJ7TYFK2dVkDJGGxl7XV46fKmjwvUYYulcwGL6hk=";
> +    };
> +    patches = [ ];
> +
> +    doCheck = false;
> +    doInstallCheck = false;
> +  });

This is the current version packaged in nixpkgs. If you need a more current version in the future, rather update it for the entire nixpkgs.

The use of overrideAttrs is [very very heavily discouraged in nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#overrideattrs-and-overridepythonattrs). New packages should really not introduce this as well.

If you find yourself needing to pin a specific version, rather try [`pythonRelaxDepsHook`](https://nixos.org/manual/nixpkgs/stable/#using-pythonrelaxdepshook) instead. If this won't do the trick, please see if you can get a fix in upstream or at least include on in the packaging, instead of just version-pinning.
