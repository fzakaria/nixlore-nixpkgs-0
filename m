From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Tue, 24 Mar 2026 17:45:26 +0000
Message-ID: <487367.rc2983290786@nixpkgs.nixlore.dev>
In-Reply-To: <487367.patch.eb194d92aef2@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev> <487367.patch.eb194d92aef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#discussion_r2983290786
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/relay.nix b/nixos/modules/services/networking/netbird/relay.nix
> @@ -0,0 +1,250 @@
> [...]
> +          umask 077
> +          echo "NB_AUTH_SECRET=$(< "$CREDENTIALS_DIRECTORY/auth-secret")" > "$RUNTIME_DIRECTORY/env"
> +        '';
> +
> +        stopIfChanged = false;
> +      };
> +
> +      systemd.services.netbird-relay.serviceConfig.EnvironmentFile = "/run/netbird-relay/env";

Does this work? According to ´systemd.exec´ it should fail because the file will be accessed befor preStart runs?
