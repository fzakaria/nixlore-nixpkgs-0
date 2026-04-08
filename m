From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Wed, 08 Apr 2026 19:22:49 +0000
Message-ID: <501943.rc3053672434@nixpkgs.nixlore.dev>
In-Reply-To: <501943.patch.25fe70567511@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev> <501943.patch.25fe70567511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#discussion_r3053672434
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
> @@ -79,6 +94,47 @@ let
> [...]
> +      fi
> +    done
> +
> +    echo "Single-node setup failed"
> +    exit 1
> +  '';
> +
> +  setupScript = if dbIsMySQL then mysqlSetupScript else postgresqlSetupScript;

There is no need to duplicate this script, see:
https://github.com/ntninja/nixpkgs/blob/8f8c170c8628ca864d41eb80078147f828cc37db/nixos/modules/services/networking/firefox-syncserver.nix#L86-L136
