From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/esphome: convert to new device builder
Date: Sun, 27 Sep 2026 19:03:20 +0000
Message-ID: <550245.rc4116555286@nixpkgs.nixlore.dev>
In-Reply-To: <550245.rc3824863826@nixpkgs.nixlore.dev>
References: <550245@nixpkgs.nixlore.dev> <550245.rc3824863826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550245#discussion_r4116555286
X-GitHub-Login: hesiod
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

I'm not quite sure I follow. Without the `ESPHOME_REMOTE_BUILD_PORT` environment variable example, I think this should be fine? If people want to override it they can simply set `remoteBuildPort`/`remoteBuildAddress`.
