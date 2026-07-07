From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Tue, 07 Jul 2026 13:43:26 +0000
Message-ID: <538524.rc3536928259@nixpkgs.nixlore.dev>
In-Reply-To: <538524.rc3535181368@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev> <538524.rc3535181368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#discussion_r3536928259
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nanobot.nix b/nixos/modules/services/misc/nanobot.nix
> @@ -0,0 +1,148 @@
> [...]
> +        XDG_CONFIG_HOME = "${cfg.stateDir}/.config";
> +      };
> +
> +      serviceConfig = {
> +        ExecStart = "${lib.getExe cfg.package} gateway --config ${configJson}";
> +        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
> +        WorkingDirectory = cfg.stateDir;
> +        StateDirectory = "nanobot";

Fixed. Added an assertion requiring `stateDir` to be under `/var/lib`, and derive `StateDirectory` from it with `lib.removePrefix`, so the managed directory and `WorkingDirectory` always agree.
