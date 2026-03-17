From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sshpiper: init at 1.5.3
Date: Tue, 17 Mar 2026 16:05:49 +0000
Message-ID: <497076.rc2947894172@nixpkgs.nixlore.dev>
In-Reply-To: <497076.patch.836b0d2b7d56@nixpkgs.nixlore.dev>
References: <497076@nixpkgs.nixlore.dev> <497076.patch.836b0d2b7d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497076#discussion_r2947894172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sshpiper.nix b/nixos/modules/services/networking/sshpiper.nix
> @@ -0,0 +1,337 @@
> [...]
> +        fi
> +        chmod 0600 ${upstreamKeyPath}
> +        chmod 0644 ${upstreamKeyPath}.pub
> +      ''
> +      + lib.optionalString (cfg.authorizedKeys != [ ]) ''
> +        cp -f ${authorizedKeysFile} ${authorizedKeysPath}
> +        chmod 0644 ${authorizedKeysPath}
> +      '';

Why not use tmpfiles?
