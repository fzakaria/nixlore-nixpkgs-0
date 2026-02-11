From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotatui: init at 0.36.2
Date: Wed, 11 Feb 2026 09:48:43 +0000
Message-ID: <485901.rc2792327166@nixpkgs.nixlore.dev>
In-Reply-To: <485901.rc2790922730@nixpkgs.nixlore.dev>
References: <485901@nixpkgs.nixlore.dev> <485901.rc2790922730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485901#discussion_r2792327166
X-GitHub-Login: LordMZTE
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

Good catch! Looks like they can both be configured in the config file. My main motivation for including these feature flags is that I wasn't aware of this and telemetry be default seemed like a bad idea. Note that telemetry is actually just a request sent whenever a song is played so the number of songs played can be tracked for fun.
