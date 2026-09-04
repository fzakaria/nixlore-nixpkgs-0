From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zerobyte: init at 0.42.0 and add module
Date: Fri, 04 Sep 2026 10:31:16 +0000
Message-ID: <557765.rc3933127844@nixpkgs.nixlore.dev>
In-Reply-To: <557765.rc3911948861@nixpkgs.nixlore.dev>
References: <557765@nixpkgs.nixlore.dev> <557765.rc3911948861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557765#discussion_r3933127844
X-GitHub-Login: pbek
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

Simplified to:
RESTIC_HOSTNAME = lib.mkDefault config.networking.hostName;
