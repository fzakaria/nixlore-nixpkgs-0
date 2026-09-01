From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Tue, 01 Sep 2026 18:44:57 +0000
Message-ID: <552984.rc3907268058@nixpkgs.nixlore.dev>
In-Reply-To: <552984.patch.fc2a29cb6a5d@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.patch.fc2a29cb6a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3907268058
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/aurral.nix b/nixos/modules/services/misc/aurral.nix
> @@ -0,0 +1,176 @@
> [...]
> +        Restart = "on-failure";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +        StateDirectory = "aurral";
> +        WorkingDirectory = "/var/lib/aurral";
> +        ReadWritePaths = "";
> +        ProtectSystem = "strict";

The module uses ProtectSystem = "strict" and confinement, so paths outside `/var/lib/aurral` must be included in `BindPaths`.  Aurral can later store `downloadFolderPath` in its database through the web UI. If that path is outside `/var/lib/aurral` and was not declared in directories, downloads will fail because the systemd sandbox will not expose it.

I would either:
- add a dedicated declarative `downloadFolder` option; or
- document clearly that every externally selected download path must also be listed in `services.aurral.directories`.
