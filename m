From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Thu, 24 Jul 2025 12:31:21 +0000
Message-ID: <427528.rc2228386611@nixpkgs.nixlore.dev>
In-Reply-To: <427528.rc2226668788@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev> <427528.rc2226668788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#discussion_r2228386611
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
> @@ -123,30 +106,92 @@ let
> [...]
> +          "CAP_NET_RAW"
> +        ];
> +        CapabilityBoundingSet = [
> +          "CAP_NET_ADMIN"
> +          "CAP_NET_RAW"
> +        ];
> +        RootDirectory = "/run/wpa_supplicant";
> +        RootDirectoryStartOnly = true;

> store paths as in /nix/store paths?

Exactly. It does so by producing a systemd override configuration from the closure information with `BindReadOnlyPath` directives for all required store paths: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/systemd-confinement.nix#L218

I hacked together a similar thing for a systemd user service via Home Manager: [ausweisapp.nix.txt](https://github.com/user-attachments/files/21411075/ausweisapp.nix.txt)

Instead of relying on `RootDirectory` like your proposal or the confinement module, it sets up an empty tmpfs with `TemporaryFileSystem = "/:ro,nodev,noexec,nosuid"`, which I felt was cleaner.
