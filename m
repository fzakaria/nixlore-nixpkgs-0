From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zerobyte: init at 0.42.0 and add module
Date: Wed, 02 Sep 2026 07:55:31 +0000
Message-ID: <557765.rc3911948861@nixpkgs.nixlore.dev>
In-Reply-To: <557765.patch.70d2c16dcc3b@nixpkgs.nixlore.dev>
References: <557765@nixpkgs.nixlore.dev> <557765.patch.70d2c16dcc3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557765#discussion_r3911948861
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zerobyte.nix b/nixos/modules/services/web-apps/zerobyte.nix
> @@ -0,0 +1,232 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    services.zerobyte.settings = {
> +      NODE_ENV = lib.mkDefault "production";
> +      HOST = lib.mkDefault "127.0.0.1";
> +      PORT = lib.mkDefault 4096;
> +      TZ = lib.mkDefault (if config.time.timeZone != null then config.time.timeZone else "UTC");
> +      RESTIC_HOSTNAME = lib.mkDefault (
> +        if config.networking.hostName != "" then config.networking.hostName else "zerobyte"

`networking.hostName` has a default value which is `config.system.nixos.distroId`. If someone used `""` as a value for this very basic, early setup config option, they should handle the consequences. Please set `RESTIC_HOSTNAME` straight to `networking.hostName`.
