From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba-wsdd: Add to Samba slice
Date: Sat, 18 Oct 2025 18:19:54 +0000
Message-ID: <451943.rc2442542987@nixpkgs.nixlore.dev>
In-Reply-To: <451943.patch.62d418974321@nixpkgs.nixlore.dev>
References: <451943@nixpkgs.nixlore.dev> <451943.patch.62d418974321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451943#discussion_r2442542987
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba-wsdd.nix b/nixos/modules/services/network-filesystems/samba-wsdd.nix
> @@ -101,6 +101,7 @@ in
>                                  ${lib.optionalString cfg.discovery "--discovery --listen '${cfg.listen}'"} \
>                                  ${lib.escapeShellArgs cfg.extraOptions}
>          '';
> +        Slice = "system-samba.slice";

Should this be hidden behind a conditional, so that it's not set when `system-samba.slice` doesn't exist?
