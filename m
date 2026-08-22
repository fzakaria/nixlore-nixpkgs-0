From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-upgrade: add networkRetries option for network probing
Date: Sat, 22 Aug 2026 18:40:53 +0000
Message-ID: <551578.rc3836739338@nixpkgs.nixlore.dev>
In-Reply-To: <551578.patch.07ebf5fe5c61@nixpkgs.nixlore.dev>
References: <551578@nixpkgs.nixlore.dev> <551578.patch.07ebf5fe5c61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551578#discussion_r3836739338
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -237,7 +249,49 @@ in
>          cfg.runGarbageCollection && config.nix.enable
>        ) "nix-gc.service";
>  
> -      serviceConfig.Type = "oneshot";
> +      serviceConfig = {

Because all this ExecStartPre stuff is nice, but there's no guarantee network does not become unavailable afterwards. So checking before doesn't guarantee the main process will succeed.

If this were a proper userspace application I'd say retries in case of network blips belongs to the application, but as the main script is also a bash script... Shouldn't it be possible to just make use of systemds `Restart*=` directives to restart the main process?
