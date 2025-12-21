From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 21 Dec 2025 15:30:24 +0000
Message-ID: <446307.rc2637897924@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2637897924
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -489,182 +429,190 @@ in
> [...]
> -          simulation_path = simulationFile;
> -          hub_dir = hubDir;
> -          index_path = lib.strings.normalizePath "${stateDir}/hub/.index.json";
> -          notification_dir = notificationsDir;
> -          plugin_dir = pluginDir;
> -          pattern_dir = patternsDir;
> +          config_dir = "/etc/crowdsec";
> +          data_dir = "/var/lib/crowdsec/data";

I decided to make those paths hardcoded because if not, I wouldn't be able to use `environment.etc` and this should simplify the code here (I think).
