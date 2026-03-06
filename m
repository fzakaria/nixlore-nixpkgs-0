From: "sebastianpetrovski" <sebastianpetrovski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] litellm: 1.80.0 -> 1.81.14
Date: Fri, 06 Mar 2026 07:46:41 +0000
Message-ID: <497015.rc2894334703@nixpkgs.nixlore.dev>
In-Reply-To: <497015.rc2893055574@nixpkgs.nixlore.dev>
References: <497015@nixpkgs.nixlore.dev> <497015.rc2893055574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497015#discussion_r2894334703
X-GitHub-Login: sebastianpetrovski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/litellm.nix b/nixos/modules/services/misc/litellm.nix
> @@ -147,7 +154,10 @@ in
>            ExecStart = "${lib.getExe cfg.package} --host \"${cfg.host}\" --port ${toString cfg.port} --config ${configFile}";
>            EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
>            WorkingDirectory = cfg.stateDir;
> -          StateDirectory = "litellm";
> +          StateDirectory = [
> +            "litellm"
> +            "litellm/ui"

hey @happysalada, you’re right that `StateDirectory = "litellm"` should make `${stateDir}` writable. In my testing, LiteLLM still initially fell back to the packaged `/nix/store` UI path unless `${stateDir}/ui` was pre-created, which is why I added `StateDirectory = "litellm/ui"`. I also found a second issue where UI files could still be read-only (`0444`/`0555`), so I’m about to push a follow-up commit that normalizes `${stateDir}/ui` permissions at startup to ensure route restructuring works reliably.
