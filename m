From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Tue, 11 Aug 2026 09:11:59 +0000
Message-ID: <427528.rc3756639102@nixpkgs.nixlore.dev>
In-Reply-To: <427528.patch.d7535dd04305@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev> <427528.patch.d7535dd04305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#discussion_r3756639102
X-GitHub-Login: doronbehar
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

Today I tried to connect to a WiFi network that required a certificate from `pkgs.cacert.unbundled`. When I tried to download that certificate manually to my `~/desktop`, just to check if it works, it didn't work due to this setting. I wonder, maybe we should set this to `"read-only"`, like [`NetworkManager.service`](https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/blob/1.58.0/data%2FNetworkManager.service.in?ref_type=tags#L28)?
