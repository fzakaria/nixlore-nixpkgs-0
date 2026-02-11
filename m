From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotatui: init at 0.36.2
Date: Wed, 11 Feb 2026 00:24:52 +0000
Message-ID: <485901.rc2790922730@nixpkgs.nixlore.dev>
In-Reply-To: <485901.patch.9911d2a60139@nixpkgs.nixlore.dev>
References: <485901@nixpkgs.nixlore.dev> <485901.patch.9911d2a60139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485901#discussion_r2790922730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotatui/package.nix b/pkgs/by-name/sp/spotatui/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  buildNoDefaultFeatures = true;
> +  buildFeatures = [
> +    "streaming"
> +    "mpris"
> +  ]
> +  ++ lib.optional withDiscordRPC "discord-rpc"
> +  ++ lib.optional withTelemetry "telemetry"
> +  ++ lib.optional withPipewireVisualizer "audio-viz";

Those features do no t seem to add any new dependencies except pipewire. Why do they need to be behind a compile flag? Can't they be turned off at runtime?
