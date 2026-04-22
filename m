From: "shuuri-labs" <shuuri-labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Wed, 22 Apr 2026 13:09:42 +0000
Message-ID: <487367.rc3124163985@nixpkgs.nixlore.dev>
In-Reply-To: <487367.rc2983290786@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev> <487367.rc2983290786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#discussion_r3124163985
X-GitHub-Login: shuuri-labs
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

Yep, this is a bug. Fixed now and tested on my actual NetBird self-hosted instance. I found a fixed a couple of extra bugs which I've detailed in my comment below
