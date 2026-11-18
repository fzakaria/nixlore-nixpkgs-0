From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Wed, 18 Nov 2026 07:14:00 +0000
Message-ID: <589625.rc4610310032@nixpkgs.nixlore.dev>
In-Reply-To: <589625.patch.7ac7ee9f0449@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.patch.7ac7ee9f0449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4610310032
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -406,6 +423,22 @@ in
>    ###### implementation
>  
>    config = lib.mkIf cfg.enable {
> +    warnings = lib.optional (cfg.extraRules != options.services.udev.extraRules.default) ''

Is this necessary? That's a lot of churn for what amounts to a little bit of renaming.
