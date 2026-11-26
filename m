From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-server: harden systemd service
Date: Thu, 26 Nov 2026 11:07:48 +0000
Message-ID: <588729.rc4707477052@nixpkgs.nixlore.dev>
In-Reply-To: <588729.patch.947f5dbf36aa@nixpkgs.nixlore.dev>
References: <588729@nixpkgs.nixlore.dev> <588729.patch.947f5dbf36aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588729#discussion_r4707477052
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/calibre-server.nix b/nixos/modules/services/misc/calibre-server.nix
> @@ -151,6 +151,40 @@ in
> [...]
>            [ "${cfg.package}/bin/calibre-server" ] ++ execFlags ++ [ "--" ] ++ cfg.libraries
>          );
> +
> +        # Hardening
> +        CapabilityBoundingSet = "";
> +        NoNewPrivileges = true;
> +        LockPersonality = true;
> +        PrivateDevices = true;

I'm not very familiar but calibre-server, but if users can plug in their ebook readers to it, then PrivateDevices=true might break that. 

Know if this sort of feature exists?
