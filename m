From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lasuite-meet{,-frontend}: 0.14.0 -> 0.15.0; lasuite-meet: refactor; nixos/lasuite-meet: refactor; nixos/lasuite-meet: add addons settings
Date: Wed, 06 May 2026 20:01:35 +0000
Message-ID: <517396.rc3197121883@nixpkgs.nixlore.dev>
In-Reply-To: <517396.patch.79ea26ed6a4f@nixpkgs.nixlore.dev>
References: <517396@nixpkgs.nixlore.dev> <517396.patch.79ea26ed6a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517396#discussion_r3197121883
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lasuite-meet/package.nix b/pkgs/by-name/la/lasuite-meet/package.nix
> @@ -1,29 +1,24 @@
> [...]
> +  python3,
> +  stdenv,
>  }:
>  let
> -  python = python3.override {
> -    self = python3;
> -    packageOverrides = (self: super: { django = super.django_5; });
> -  };

Let's keep Django pinned. When I move the package set from django_5 to django_6 I don't want to update or break every app.
