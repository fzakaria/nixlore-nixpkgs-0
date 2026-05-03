From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rustical: init
Date: Sun, 03 May 2026 08:42:32 +0000
Message-ID: <516007.rc3177861392@nixpkgs.nixlore.dev>
In-Reply-To: <516007.patch.5dd7402a8320@nixpkgs.nixlore.dev>
References: <516007@nixpkgs.nixlore.dev> <516007.patch.5dd7402a8320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516007#discussion_r3177861392
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rustical.nix b/nixos/modules/services/web-apps/rustical.nix
> @@ -0,0 +1,177 @@
> [...]
> +      description = "RustiCal CalDav/CardDav server";
> +      documentation = [ "https://lennart-k.github.io/rustical/" ];
> +      wantedBy = [ "multi-user.target" ];
> +      restartTriggers = [ configFile ];
> +
> +      serviceConfig = {
> +        DynamicUser = true;
> +        ExecStart = lib.getExe cfg.package;

How about using `"${lib.getExe cfg.package} --config-file ${configFile}"` instead of using `/etc/rustical.config.toml`?
