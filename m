From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba-wsdd: Add to Samba slice
Date: Sun, 19 Oct 2025 19:19:52 +0000
Message-ID: <451943.rc2443451840@nixpkgs.nixlore.dev>
In-Reply-To: <451943.rc2442542987@nixpkgs.nixlore.dev>
References: <451943@nixpkgs.nixlore.dev> <451943.rc2442542987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451943#discussion_r2443451840
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba-wsdd.nix b/nixos/modules/services/network-filesystems/samba-wsdd.nix
> @@ -101,6 +101,7 @@ in
>                                  ${lib.optionalString cfg.discovery "--discovery --listen '${cfg.listen}'"} \
>                                  ${lib.escapeShellArgs cfg.extraOptions}
>          '';
> +        Slice = "system-samba.slice";

This is somewhat due to the fact that samba-wsdd is split off from samba itself, as in they're defined in different files and can be enabled independently. I'm not sure if there ever is a reason to enable samba-wsdd without enabling samba itself to be honest, but it seems to be a configuration we allow.

The slice is defined in the Samba module here: https://github.com/h7x4/nixpkgs/blob/1d341245939489cd90345ba333e07d24e4fe10ef/nixos/modules/services/network-filesystems/samba.nix#L225-L227
However, the slice definition is only required for the description. In theory, we could just duplicate the slice definition here in samba-wsdd, but I'm not sure whether that's helpful overall.
