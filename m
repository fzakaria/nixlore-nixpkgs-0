From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-cpp: switch to RFC42-style settings
Date: Mon, 08 Jun 2026 15:49:05 +0000
Message-ID: <528626.rc3374560351@nixpkgs.nixlore.dev>
In-Reply-To: <528626.patch.260d1c6c8158@nixpkgs.nixlore.dev>
References: <528626@nixpkgs.nixlore.dev> <528626.patch.260d1c6c8158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528626#discussion_r3374560351
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
> @@ -2,168 +2,156 @@
> [...]
> +      description = "llama.cpp HTTP server";
> +      wants = [ "network.target" ];
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
> 
>        serviceConfig = {
> -        Type = "idle";
> -        KillSignal = "SIGINT";

FYI incase this wasn't intentional.  This was removed, the default will be SIGTERM.  I forget why I set this to SIGINT, so I don't care if it changes.
