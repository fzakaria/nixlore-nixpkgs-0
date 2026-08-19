From: "rudenkornk" <rudenkornk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add pkcs11 option for smartcard/TPM EAP-TLS
Date: Wed, 19 Aug 2026 21:46:15 +0000
Message-ID: <550650.rc3816954271@nixpkgs.nixlore.dev>
In-Reply-To: <550650.rc3794383506@nixpkgs.nixlore.dev>
References: <550650@nixpkgs.nixlore.dev> <550650.rc3794383506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550650#discussion_r3816954271
X-GitHub-Login: rudenkornk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -131,6 +147,11 @@ let
>              "+${pkgs.coreutils}/bin/mkdir -p /run/wpa_supplicant/client"
>              "+${pkgs.coreutils}/bin/chown wpa_supplicant:wpa_supplicant /run/wpa_supplicant/client"
>              "+${pkgs.coreutils}/bin/chmod g=u /run/wpa_supplicant/client"
> +          ]
> +          ++ lib.optionals (cfg.enableHardening && cfg.pkcs11.enable) [
> +            # tpm2-pkcs11 refuses to use a token store it cannot write.
> +            "-+${pkgs.coreutils}/bin/chgrp --recursive wpa_supplicant /etc/tpm2_pkcs11"

Yeah, that was too rough.
I reworked this to more precise `tss` group access from `tpm2.nix` module side.
