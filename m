From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: migrate from gnome-keyring to oo7
Date: Thu, 09 Jul 2026 05:03:00 +0000
Message-ID: <539810.rc3549009393@nixpkgs.nixlore.dev>
In-Reply-To: <539810.rc3548898486@nixpkgs.nixlore.dev>
References: <539810@nixpkgs.nixlore.dev> <539810.rc3548898486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539810#discussion_r3549009393
X-GitHub-Login: salva09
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

I'm also thinking if this version keeping is really necessary? As this change will only be present on 26.11 (as that is where master is at) so the gnome-keyring condition will always be false. And I don't know if the oo7 module alongside this changes would be backported into 26.05
