From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] partydeck: init at 0.8.6
Date: Thu, 21 May 2026 01:45:06 +0000
Message-ID: <522351.rc3278132896@nixpkgs.nixlore.dev>
In-Reply-To: <522351.patch.f0bf4bbba319@nixpkgs.nixlore.dev>
References: <522351@nixpkgs.nixlore.dev> <522351.patch.f0bf4bbba319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522351#discussion_r3278132896
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamescope-kbm/package.nix b/pkgs/by-name/ga/gamescope-kbm/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    ''
> +    +
> +      builtins.replaceStrings [ "$out/bin/gamescope" ] [ "$out/bin/gamescope-kbm" ]
> +        previousAttrs.postInstall;
> +
> +    # Do not inherit gamescope's update script; this fork is pinned to a
> +    # PartyDeck commit and does not follow ValveSoftware/gamescope releases.
> +    passthru = { };

Unsetting `nix-update-script` on it's own does not actually stop automatic updates, rather they'll just use `nixpkgs-update` instead of `nix-update` now (see https://github.com/NixOS/nixpkgs/pull/502056)

If you want to stop the update bot fully, you'll need to add `# nixpkgs-update: no auto update` to `src`, see https://nix-community.github.io/nixpkgs-update/nixpkgs-maintainer-faq/
