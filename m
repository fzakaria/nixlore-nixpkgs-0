From: "efficacy38" <efficacy38@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Mon, 20 Apr 2026 14:50:08 +0000
Message-ID: <494870.rc3111539775@nixpkgs.nixlore.dev>
In-Reply-To: <494870.rc3040548665@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.rc3040548665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3111539775
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/web-service.nix b/nixos/modules/services/backup/kopia/web-service.nix
> @@ -0,0 +1,164 @@
> [...]
> +
> +            tlsKeyFile = lib.mkOption {
> +              type = with lib.types; nullOr str;
> +              default = null;
> +              description = ''
> +                Path to a TLS key file for the Kopia web server.
> +              '';
> +            };

Currently, I don't want to add so much complexity to this web component; it should only start when someone needs to view the Kopia repository's content. If we want to enhance this module's web server, we may also need to implement the server-side user implementation, which is beyond the current backup implementation, I think.
