From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gdm: update `gdm-greeter` user homes, add warning for pulseaudio
Date: Wed, 03 Jun 2026 11:49:20 +0000
Message-ID: <521789.rc3348185081@nixpkgs.nixlore.dev>
In-Reply-To: <521789.rc3348132651@nixpkgs.nixlore.dev>
References: <521789@nixpkgs.nixlore.dev> <521789.rc3348132651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521789#discussion_r3348185081
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
> @@ -200,6 +200,8 @@ in
>  
>    config = lib.mkIf cfg.enable {
>  
> +    warnings = lib.optional config.services.pulseaudio.enable "Support for Pulseaudio + gdm will be removed in NixOS 26.11";

This might be poorly worded, my plan wasn't to disallow evaluation of gdm+pulse; but I don't know if we'll be able to keep the workaround of https://github.com/nixos/nixpkgs/blob/82ed78a9ee81eada31b619ebcdbb248daa123b9a/nixos/modules/services/display-managers/gdm.nix#L28-L42 to fix the issues listed in the linked archlinux wiki talk.
I also don't know if these issues are still around almost 10 years later; I just saw Fedora dropped the configuration as well, as they're exclusively supporting pipewire now.
