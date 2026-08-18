From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Tue, 18 Aug 2026 06:57:18 +0000
Message-ID: <552984.rc3801727777@nixpkgs.nixlore.dev>
In-Reply-To: <552984.patch.fc2a29cb6a5d@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.patch.fc2a29cb6a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3801727777
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/aurral.nix b/nixos/modules/services/misc/aurral.nix
> @@ -0,0 +1,171 @@
> [...]
> +        ExecStart = lib.getExe cfg.package;
> +        Restart = "on-failure";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +        RuntimeDirectory = "aurral";
> +        StateDirectory = "aurral";
> +        RootDirectory = "/run/aurral";

Maybe you could make use of `systemd.services.<name>.confinement` instead of setting up the chroot env yourself, so it is more consistent with the rest?
