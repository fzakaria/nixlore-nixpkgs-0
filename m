From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Thu, 25 Sep 2025 11:58:48 +0000
Message-ID: <427528.rc2378846638@nixpkgs.nixlore.dev>
In-Reply-To: <427528.rc2378670816@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev> <427528.rc2378670816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#discussion_r2378846638
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wpa_supplicant/unprivileged-daemon.patch b/pkgs/os-specific/linux/wpa_supplicant/unprivileged-daemon.patch
> @@ -0,0 +1,96 @@
> [...]
> +--- a/wpa_supplicant/wpa_cli.c
> ++++ b/wpa_supplicant/wpa_cli.c
> +@@ -44,10 +44,10 @@ static int wpa_cli_attached = 0;
> + static int wpa_cli_connected = -1;
> + static int wpa_cli_last_id = 0;
> + #ifndef CONFIG_CTRL_IFACE_DIR
> +-#define CONFIG_CTRL_IFACE_DIR "/var/run/wpa_supplicant"
> ++#define CONFIG_CTRL_IFACE_DIR "/run/wpa_supplicant/control"

It's not cosmetics, see the commit message of the patch. I could keep the same location, but would have to change the setup code, so the patch will likely be more complex.
