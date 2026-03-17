From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sshpiper: init at 1.5.3
Date: Tue, 17 Mar 2026 16:06:01 +0000
Message-ID: <497076.rc2947895812@nixpkgs.nixlore.dev>
In-Reply-To: <497076.patch.836b0d2b7d56@nixpkgs.nixlore.dev>
References: <497076@nixpkgs.nixlore.dev> <497076.patch.836b0d2b7d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497076#discussion_r2947895812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sshpiper.nix b/nixos/modules/services/networking/sshpiper.nix
> @@ -0,0 +1,337 @@
> [...]
> +
> +      preStart = ''
> +        if [ ! -f ${upstreamKeyPath} ]; then
> +          ${lib.getExe' pkgs.openssh "ssh-keygen"} -t ed25519 \
> +            -f ${upstreamKeyPath} -N "" -C "sshpiper-upstream"
> +        fi
> +        chmod 0600 ${upstreamKeyPath}
> +        chmod 0644 ${upstreamKeyPath}.pub

Please use umask instead.
