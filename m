From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Fri, 20 Nov 2026 19:38:26 +0000
Message-ID: <589625.rc4646857993@nixpkgs.nixlore.dev>
In-Reply-To: <589625.patch.7ac7ee9f0449@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.patch.7ac7ee9f0449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4646857993
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -406,6 +423,22 @@ in
>    ###### implementation
>  
>    config = lib.mkIf cfg.enable {
> +    warnings = lib.optional (cfg.extraRules != options.services.udev.extraRules.default) ''

`options.services.udev.extraRules.default` seems like a very roundabout way of saying `""`.
I also think it makes more sense to just check that it's empty, even if someone changes the default later, to indicate that they should use the new option instead.
