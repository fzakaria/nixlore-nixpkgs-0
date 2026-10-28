From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Allow jukebox mode to work
Date: Wed, 28 Oct 2026 19:14:55 +0000
Message-ID: <579919.rc4404996944@nixpkgs.nixlore.dev>
In-Reply-To: <579919.rc4404646358@nixpkgs.nixlore.dev>
References: <579919@nixpkgs.nixlore.dev> <579919.rc4404646358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579919#discussion_r4404996944
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -264,6 +264,21 @@ in
>              MemoryDenyWriteExecute = false;
>              UMask = "0066";
>              ProtectHostname = true;
> +          }
> +          // optionalAttrs (!(cfg.settings.Jukebox.Enabled or false)) {
> +            # Implemented via kernel mount namespaces
> +            # systemd says to use when you want to block all devices
> +            PrivateDevices = true;

No, the optionalAttrs makes this not needed.
