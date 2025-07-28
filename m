From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix eval
Date: Mon, 28 Jul 2025 10:39:44 +0000
Message-ID: <428709.rc2235808819@nixpkgs.nixlore.dev>
In-Reply-To: <428709.patch.58def163c0d1@nixpkgs.nixlore.dev>
References: <428709@nixpkgs.nixlore.dev> <428709.patch.58def163c0d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428709#discussion_r2235808819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1058,24 +1058,22 @@ in
> [...]
> -        lib.mkDefault (
> -          if pkgs ? nextcloud then
> -            throw ''
> -              The `pkgs.nextcloud`-attribute has been removed. If it's supposed to be the default
> -              nextcloud defined in an overlay, please set `services.nextcloud.package` to
> -              `pkgs.nextcloud`.
> -            ''
> -          else if versionOlder stateVersion "24.05" then

It wanted to versionOlder from the with pkgs, so pkgs.versionOlder which does not exist @6543
