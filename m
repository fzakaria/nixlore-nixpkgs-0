From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lasuite-meet{,-frontend}: 0.14.0 -> 0.15.0; lasuite-meet: refactor; nixos/lasuite-meet: refactor; nixos/lasuite-meet: add addons settings
Date: Wed, 06 May 2026 20:05:38 +0000
Message-ID: <517396.rc3197145419@nixpkgs.nixlore.dev>
In-Reply-To: <517396.patch.79ea26ed6a4f@nixpkgs.nixlore.dev>
References: <517396@nixpkgs.nixlore.dev> <517396.patch.79ea26ed6a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517396#discussion_r3197145419
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-meet/addon-outlook.nix b/pkgs/by-name/la/lasuite-meet/addon-outlook.nix
> @@ -0,0 +1,39 @@
> [...]
> +  libsecret,
> +}:
> +let
> +  common = callPackage ./common.nix { };
> +in
> +buildNpmPackage (finalAttrs: {
> +  pname = "lasuite-meet-addon-outlook";
> +  inherit (common) src version meta;

I think we should customize meta.description here and for mail.
