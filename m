From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fints: 4.2.4 -> 5.0.0
Date: Wed, 18 Feb 2026 20:39:13 +0000
Message-ID: <478074.rc2824349903@nixpkgs.nixlore.dev>
In-Reply-To: <478074.rc2824258559@nixpkgs.nixlore.dev>
References: <478074@nixpkgs.nixlore.dev> <478074.rc2824258559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478074#discussion_r2824349903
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

Can I instead set `dependencies = [ python3Packages.fints_4 ];` below, or does `overrideScope` do something in addition to that?
