From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: migrate from gnome-keyring to oo7
Date: Thu, 09 Jul 2026 04:31:46 +0000
Message-ID: <539810.rc3548898486@nixpkgs.nixlore.dev>
In-Reply-To: <539810.patch.71dadf01228a@nixpkgs.nixlore.dev>
References: <539810@nixpkgs.nixlore.dev> <539810.patch.71dadf01228a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539810#discussion_r3548898486
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -164,15 +164,16 @@ in
>      networking.networkmanager.enable = lib.mkDefault true;
>      services.acpid.enable = lib.mkDefault true;
>      services.avahi.enable = lib.mkDefault true;
> -    services.gnome.gnome-keyring.enable = lib.mkDefault true;
> +    services.gnome.gnome-keyring.enable = lib.mkDefault (lib.versionOlder lib.version "26.11");
> +    services.oo7.enable = lib.mkDefault (lib.versionAtLeast lib.version "26.11");

If we're going to predicate this on a version after all, why don't we use `stateVersion` instead?
