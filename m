From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: 2025.8.0 -> 2025.8.1
Date: Thu, 14 Aug 2025 10:37:17 +0000
Message-ID: <432915.rc2276250990@nixpkgs.nixlore.dev>
In-Reply-To: <432915.rc2275798551@nixpkgs.nixlore.dev>
References: <432915@nixpkgs.nixlore.dev> <432915.rc2275798551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432915#discussion_r2276250990
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/update-component-packages.py b/pkgs/servers/home-assistant/update-component-packages.py
> @@ -1,5 +1,5 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i python3 -p "python3.withPackages (ps: with ps; [ packaging rich ])" -p pyright ruff isort
> +#! nix-shell -i python3 -p "python3.withPackages (ps: with ps; [ packaging rich ])" -p pyright ruff isort nixfmt

> I'm not manually attaching to the shell in the repo root, if that's what you're asking.

Unfortunately, that's what we need to expect, though. You'd either need to enter `nix-shell` manually or have `direnv` set up.

That's because `nixfmt` only works by accident, because it doesn't have configuration (right now). As soon as we have configuration for it, which happens via treefmt-nix, a `nixfmt` (or `nixfmt-rfc-style`) that you get directly from whatever nixpkgs this update script takes packages from... it would result in different formatting results.
