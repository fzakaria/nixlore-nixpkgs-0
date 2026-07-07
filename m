From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Tue, 07 Jul 2026 13:43:33 +0000
Message-ID: <538524.rc3536929034@nixpkgs.nixlore.dev>
In-Reply-To: <538524.rc3535246346@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev> <538524.rc3535246346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#discussion_r3536929034
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nanobot.nix b/nixos/modules/services/misc/nanobot.nix
> @@ -0,0 +1,148 @@
> [...]
> +
> +      environment = {
> +        HOME = cfg.stateDir;
> +        XDG_DATA_HOME = "${cfg.stateDir}/.local/share";
> +        XDG_CONFIG_HOME = "${cfg.stateDir}/.config";
> +      };
> +
> +      serviceConfig = {

Added `wants` and `after = [ "network-online.target" ]`.
