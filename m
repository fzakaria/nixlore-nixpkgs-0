From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 25.6.1 -> 25.8
Date: Tue, 12 Aug 2025 02:41:13 +0000
Message-ID: <432804.rc2268435444@nixpkgs.nixlore.dev>
In-Reply-To: <432804.rc2268328091@nixpkgs.nixlore.dev>
References: <432804@nixpkgs.nixlore.dev> <432804.rc2268328091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432804#discussion_r2268435444
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -177,51 +159,59 @@ in
> [...]
> -            ProtectKernelTunables = true;
> -            ProtectProc = "invisible";
> -            ProtectSystem = "strict";
> -            RemoveIPC = true;
> -            RestrictNamespaces = true;
> -            RestrictSUIDSGID = true;
> -          };
> +            PRESSURE_VESSEL_IMPORT_OPENXR_1_RUNTIMES = mkIf cfg.steam.importOXRRuntimes "1";

That variable allows Steam to automatically discover OpenXR runtimes (WiVRn). We add it to the WiVRn service so it knows it's set and won't tell the user to add game launch arguments
