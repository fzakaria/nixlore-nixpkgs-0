From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/esphome: convert to new device builder
Date: Sat, 17 Oct 2026 14:54:17 +0000
Message-ID: <550245.rc4303120737@nixpkgs.nixlore.dev>
In-Reply-To: <550245.rc3824863826@nixpkgs.nixlore.dev>
References: <550245@nixpkgs.nixlore.dev> <550245.rc3824863826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550245#discussion_r4303120737
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
> @@ -11,26 +11,42 @@ let
> [...]
> -      "--address ${cfg.address} --port ${toString cfg.port}";
> +      "--host ${cfg.address} --port ${toString cfg.port}";
> +
> +  esphomeParams = [
> +    esphomeHttpParams
> +    "--log-level ${cfg.logLevel}"
> +    "--remote-build-host ${cfg.remoteBuildAddress}"
> +    "--remote-build-port ${toString cfg.remoteBuildPort}"

That's true, without it in the example I think the potential for confusion is minimal
