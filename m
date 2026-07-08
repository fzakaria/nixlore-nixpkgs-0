From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Wed, 08 Jul 2026 02:57:27 +0000
Message-ID: <538524.rc3540936603@nixpkgs.nixlore.dev>
In-Reply-To: <538524.rc3535181368@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev> <538524.rc3535181368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#discussion_r3540936603
X-GitHub-Login: hatch01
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

I am not a fan of this.
Because now stateDir can only be `/var/lib/{The par that can change}`
So we can rename it stateDirectoryName and remove the assert if we keep this implementation.
But this one does not allow moving to something else completely (for example, in my server I have many things stored in `/storage/...` my btrfs raid pool).

So for me, we can (need to choose) : 
- Rename the option to `stateDirectoryName` and enforce `/var/lib`
- Drop the option, as I don't think the user will bother with what the name of the dir is if it has to stay in `/var/lib`
- For full personalization for the end user: drop DynamicUser, add `systemd.tmpfiles.rules`, add `ReadWritePaths` with `ProtectSystem = "strict"`, remove `StateDirectory/WorkingDirectory`, and specify in the config where to write for the service
