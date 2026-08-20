From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/esphome: convert to new device builder
Date: Thu, 20 Aug 2026 19:52:43 +0000
Message-ID: <550245.rc3824863826@nixpkgs.nixlore.dev>
In-Reply-To: <550245.patch.b318cffd3b33@nixpkgs.nixlore.dev>
References: <550245@nixpkgs.nixlore.dev> <550245.patch.b318cffd3b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550245#discussion_r3824863826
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

Unconditionally setting this isn't necessarily a good idea as this overwrites the env var `ESPHOME_REMOTE_BUILD_PORT`: https://github.com/esphome/device-builder/blob/1.6.1/esphome_device_builder/controllers/config/settings.py#L208-L213
