From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rustical: init
Date: Sun, 03 May 2026 11:16:39 +0000
Message-ID: <516007.rc3178022467@nixpkgs.nixlore.dev>
In-Reply-To: <516007.rc3177861392@nixpkgs.nixlore.dev>
References: <516007@nixpkgs.nixlore.dev> <516007.rc3177861392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516007#discussion_r3178022467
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

I'd recommend using --config-path as it's a common convention in NixOS modules — for example, both nginx and userborn pass their config file directly in ExecStart. That said, placing the config under /etc is also reasonable if users are expected to interact with the Rustical CLI directly for manual configuration. Either way works, so I'll leave the call to you.
