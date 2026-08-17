From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add pkcs11 option for smartcard/TPM EAP-TLS
Date: Mon, 17 Aug 2026 07:02:58 +0000
Message-ID: <550650.rc3794383506@nixpkgs.nixlore.dev>
In-Reply-To: <550650.patch.2dca23ab8aa0@nixpkgs.nixlore.dev>
References: <550650@nixpkgs.nixlore.dev> <550650.patch.2dca23ab8aa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550650#discussion_r3794383506
X-GitHub-Login: rnhmjoj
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

Won't this clash with other services/users? Is /etc/tpm2_pkcs11 specific to wpa_supplicant?
