From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autossh-ng: more accurate systemd unit readiness
Date: Tue, 31 Mar 2026 09:35:45 +0000
Message-ID: <503031.rc3014701953@nixpkgs.nixlore.dev>
In-Reply-To: <503031.patch.4b224eefdd48@nixpkgs.nixlore.dev>
References: <503031@nixpkgs.nixlore.dev> <503031.patch.4b224eefdd48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503031#discussion_r3014701953
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/autossh-ng.nix b/nixos/modules/services/networking/autossh-ng.nix
> @@ -117,11 +119,16 @@ in
> [...]
> +                '';
>                in
>                ''
>                  ${pkgs.openssh}/bin/ssh \
>                    -o "ServerAliveInterval 30" \
>                    -o "ServerAliveCountMax 3" \
> +                  -o "PermitLocalCommand=yes" \
> +                  -o "LocalCommand \"${ready}\"" \

Are the inner double quotes really necessary here? `${ready}` will be a store path with no spaces
