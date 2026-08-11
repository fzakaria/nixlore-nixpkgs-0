From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Tue, 11 Aug 2026 19:58:23 +0000
Message-ID: <427528.rc3761268621@nixpkgs.nixlore.dev>
In-Reply-To: <427528.rc3756639102@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev> <427528.rc3756639102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#discussion_r3761268621
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -128,32 +111,100 @@ let
> [...]
> +        NoNewPrivileges = true;
> +        PrivateDevices = true;
> +        PrivateMounts = true;
> +        PrivateTmp = true;
> +        PrivateUsers = false;
> +        ProtectClock = true;
> +        ProtectControlGroups = true;
> +        ProtectHome = true;

I think there's really no good reason for wpa_supplicant to access users home directories. The certificates can be installed in /etc/wpa_supplicant. For cacert (/etc/ssl/trust-source, really) I think it should trusted by default, but I haven't looked into this.
