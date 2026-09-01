From: "hrenard" <hrenard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Tue, 01 Sep 2026 20:27:06 +0000
Message-ID: <552984.rc3908131622@nixpkgs.nixlore.dev>
In-Reply-To: <552984.rc3907268058@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.rc3907268058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3908131622
X-GitHub-Login: hrenard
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

Yeah, I'm not very confident giving access to all the filesystem to an app vibe coded...

I changed a little the wording, tell me if you think it's not explicit enough.
