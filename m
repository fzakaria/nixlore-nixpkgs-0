From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wivrn: Fix application starter
Date: Wed, 24 Jun 2026 20:51:38 +0000
Message-ID: <534786.rc3470217146@nixpkgs.nixlore.dev>
In-Reply-To: <534786.patch.1ef4468b7d8c@nixpkgs.nixlore.dev>
References: <534786@nixpkgs.nixlore.dev> <534786.patch.1ef4468b7d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534786#discussion_r3470217146
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -184,6 +196,11 @@ in
>              IPC_EXIT_ON_DISCONNECT = "off";
>              PRESSURE_VESSEL_IMPORT_OPENXR_1_RUNTIMES = mkIf cfg.steam.importOXRRuntimes "1";
>            } cfg.monadoEnvironment;
> +          # WiVRn scans for .desktop files in $XDG_DATA_DIRS for the application launcher,
> +          # which will execute the command in Exec when selected in the headset. If the
> +          # Exec path isn't absolute, it will be resolved relative to $PATH, so we must
> +          # not override the value of $PATH.
> +          enableDefaultPath = false;

Whats the purpose of this in the context of this PR? Just out of curiosity
