From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: dont stop trying to start
Date: Mon, 31 Aug 2026 17:53:33 +0000
Message-ID: <558477.rc3896971834@nixpkgs.nixlore.dev>
In-Reply-To: <558477.patch.4ccad09a68e7@nixpkgs.nixlore.dev>
References: <558477@nixpkgs.nixlore.dev> <558477.patch.4ccad09a68e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558477#discussion_r3896971834
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -1012,7 +1012,10 @@ in
>            User = "hass";
>            Group = "hass";
>            WorkingDirectory = cfg.configDir;
> -          Restart = "on-failure";
> +          Restart = "always";

We can talk about changing this but I suggest leaving the rest up to systemd or the user.
I don't see the point of setting it to always since we don't want HA to restart e.g. if it's shutdown from the UI.
