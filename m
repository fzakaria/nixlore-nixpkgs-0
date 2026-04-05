From: "cashmeredev" <cashmeredev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sshpiper: init at 1.5.3
Date: Sun, 05 Apr 2026 19:15:35 +0000
Message-ID: <497076.rc3037244167@nixpkgs.nixlore.dev>
In-Reply-To: <497076.rc2947894172@nixpkgs.nixlore.dev>
References: <497076@nixpkgs.nixlore.dev> <497076.rc2947894172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497076#discussion_r3037244167
X-GitHub-Login: cashmeredev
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

Fixed, using systemd.tmpfiles.rules with L+ now.
