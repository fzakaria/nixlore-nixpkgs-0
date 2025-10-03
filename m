From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: automated login using Setup Keys file
Date: Fri, 03 Oct 2025 11:28:37 +0000
Message-ID: <444291.rc2401586517@nixpkgs.nixlore.dev>
In-Reply-To: <444291.patch.8dbd7f2d3857@nixpkgs.nixlore.dev>
References: <444291@nixpkgs.nixlore.dev> <444291.patch.8dbd7f2d3857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444291#discussion_r2401586517
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -645,6 +668,77 @@ in
> [...]
> +            /*
> +              might want to do something similar to the docker entrypoint (watching log messages) instead
> +              see might want to do something similar to https://github.com/netbirdio/netbird/blob/dc30dcacce4c322502975f1f491e6774efd7e1e9/client/netbird-entrypoint.sh
> +            */
> +            script = ''
> +              set -x
> +              nb='${lib.getExe client.wrapper}'
> +              keyFile="''${NB_SETUP_KEY_FILE:-"/run/credentials/${client.service.name}.service/setup-key"}"

That fallback is not documented in the option and a bit surprising
